import env from './config/env.js';
import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import { clerkMiddleware } from '@clerk/express';
import { checkDatabaseHealth } from './db/pool.js';
import { warmUpAiService } from './services/aiClient.js';
import { errorHandler, notFoundHandler } from './middleware/errorHandler.js';
import telemetryRoutes from './routes/telemetry.routes.js';
import curriculumRoutes from './routes/curriculum.routes.js';
import notesRoutes from './routes/notes.routes.js';
import progressRoutes from './routes/progress.routes.js';
import aiRoutes from './routes/ai.routes.js';
import projectsRoutes from './routes/projects.routes.js';
import profileRoutes from './routes/profile.routes.js';
import feedbackRoutes from './routes/feedback.routes.js';
import adminRoutes from './routes/admin.routes.js';

export const app = express();

app.set('trust proxy', 1);

app.use(helmet());

const allowedOrigins = new Set(
  env.frontendUrl
    .split(',')
    .map((origin) => origin.trim().replace(/\/+$/, ''))
    .filter(Boolean)
);

app.use(
  cors({
    origin(origin, callback) {
      if (!origin) {
        return callback(null, true);
      }
      const normalizedOrigin = origin.trim().replace(/\/+$/, '');
      return callback(null, allowedOrigins.has(normalizedOrigin));
    },
    credentials: true,
    methods: ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization', 'X-Visitor-Id'],
  })
);

const standardJsonParser = express.json({ limit: '2mb' });
const adminJsonParser = express.json({ limit: '10mb' });

app.use((req, res, next) => {
  if (req.path === '/api/admin' || req.path.startsWith('/api/admin/')) {
    return adminJsonParser(req, res, next);
  }
  return standardJsonParser(req, res, next);
});
app.use(express.urlencoded({ extended: false }));

app.use(
  clerkMiddleware({
    publishableKey: env.clerkPublishableKey,
    secretKey: env.clerkSecretKey,
  })
);

app.get('/api/health', async (req, res) => {
  const shouldWarmAi = req.query.warmup === '1' || req.query.warmup === 'true';
  if (shouldWarmAi) {
    warmUpAiService();
  }

  try {
    const db = await checkDatabaseHealth();
    const isHealthy = Boolean(db?.connected);
    return res.status(isHealthy ? 200 : 503).json({
      status: isHealthy ? 'ok' : 'degraded',
      service: 'buildora-api-server',
      database: isHealthy ? 'connected' : 'disconnected',
      aiWarmupTriggered: shouldWarmAi,
      timestamp: new Date().toISOString(),
    });
  } catch (err) {
    console.error('Health check database probe failed:', err?.message || err?.code || err);
    return res.status(503).json({
      status: 'error',
      service: 'buildora-api-server',
      database: 'disconnected',
      aiWarmupTriggered: shouldWarmAi,
      timestamp: new Date().toISOString(),
    });
  }
});

app.use('/api', telemetryRoutes);
app.use('/api', curriculumRoutes);
app.use('/api', notesRoutes);
app.use('/api', progressRoutes);
app.use('/api', aiRoutes);
app.use('/api', projectsRoutes);
app.use('/api', profileRoutes);
app.use('/api', feedbackRoutes);
app.use('/api/admin', adminRoutes);

app.use(notFoundHandler);
app.use(errorHandler);

export default app;
