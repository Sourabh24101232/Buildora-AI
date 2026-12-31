import { Router } from 'express';
import rateLimit from 'express-rate-limit';
import { requireAuth } from '../middleware/auth.js';
import { askBuildoraAi, askBuildoraAiStream } from '../controllers/ai.controller.js';

const router = Router();

const aiAskLimiter = rateLimit({
  windowMs: 60 * 1000,
  max: 20,
  standardHeaders: 'draft-7',
  legacyHeaders: false,
  keyGenerator: (req) => (req.user?.id ? `user:${req.user.id}` : req.ip),
  handler: (_req, res) => {
    res.status(429).json({
      error: {
        code: 'RATE_LIMITED',
        message: 'Too many Ask Buildora AI requests. Please wait a minute before trying again.',
      },
    });
  },
});

router.post('/ai/ask', requireAuth, aiAskLimiter, askBuildoraAi);
router.post('/ai/ask/stream', requireAuth, aiAskLimiter, askBuildoraAiStream);

export default router;
