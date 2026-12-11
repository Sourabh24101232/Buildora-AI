import env from './config/env.js';
import app from './app.js';
import { checkDatabaseHealth, closePool } from './db/pool.js';

let server;
let isShuttingDown = false;

async function shutdown(signal) {
  if (isShuttingDown) return;
  isShuttingDown = true;
  console.log(`Received ${signal}. Closing Buildora API server...`);

  if (server) {
    await new Promise((resolve) => server.close(resolve));
  }
  await closePool();
  process.exit(0);
}

process.on('SIGINT', () => {
  void shutdown('SIGINT');
});

process.on('SIGTERM', () => {
  void shutdown('SIGTERM');
});

async function startServer() {
  try {
    await checkDatabaseHealth();
    server = app.listen(env.port, () => {
      console.log(`Buildora API server listening on http://localhost:${env.port} (${env.nodeEnv})`);
    });
  } catch (err) {
    console.error('Failed to start Buildora API server:', err?.message || err?.code || err);
    await closePool();
    process.exit(1);
  }
}

void startServer();
