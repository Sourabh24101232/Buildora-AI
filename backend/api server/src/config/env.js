import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import dotenv from 'dotenv';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const envPath = path.resolve(__dirname, '../../.env');

dotenv.config({ path: envPath });

const REQUIRED_ENV_KEYS = [
  'DATABASE_URL',
  'CLERK_PUBLISHABLE_KEY',
  'CLERK_SECRET_KEY',
  'FRONTEND_URL',
  'AI_SERVICE_URL',
  'INTERNAL_AI_SECRET',
];

const missingKeys = REQUIRED_ENV_KEYS.filter((key) => {
  const value = process.env[key];
  return typeof value !== 'string' || value.trim().length === 0;
});

if (missingKeys.length > 0) {
  throw new Error(
    `Missing required environment variables in backend/api server/.env: ${missingKeys.join(', ')}`
  );
}

const rawPort = process.env.PORT ?? '5000';
const parsedPort = Number.parseInt(rawPort, 10);

if (!Number.isInteger(parsedPort) || parsedPort <= 0 || parsedPort > 65535) {
  throw new Error(`Invalid PORT value: "${rawPort}". Expected an integer between 1 and 65535.`);
}

const stripTrailingSlash = (url) => url.trim().replace(/\/+$/, '');
const trimOptional = (value) => (typeof value === 'string' ? value.trim() : '');

function readCloudinaryConfig(parsedEnv = {}) {
  const cloudName =
    trimOptional(process.env.CLOUDINARY_CLOUD_NAME) ||
    trimOptional(parsedEnv.CLOUDINARY_CLOUD_NAME);
  const apiKey =
    trimOptional(process.env.CLOUDINARY_API_KEY) || trimOptional(parsedEnv.CLOUDINARY_API_KEY);
  const apiSecret =
    trimOptional(process.env.CLOUDINARY_API_SECRET) ||
    trimOptional(parsedEnv.CLOUDINARY_API_SECRET);
  const folder =
    trimOptional(process.env.CLOUDINARY_FOLDER) ||
    trimOptional(parsedEnv.CLOUDINARY_FOLDER) ||
    'buildora/contributors';

  return Object.freeze({ cloudName, apiKey, apiSecret, folder });
}

export const env = Object.freeze({
  nodeEnv: (process.env.NODE_ENV || 'development').trim(),
  isProduction: (process.env.NODE_ENV || 'development').trim() === 'production',
  port: parsedPort,
  databaseUrl: process.env.DATABASE_URL.trim(),
  clerkPublishableKey: process.env.CLERK_PUBLISHABLE_KEY.trim(),
  clerkSecretKey: process.env.CLERK_SECRET_KEY.trim(),
  frontendUrl: stripTrailingSlash(process.env.FRONTEND_URL),
  aiServiceUrl: stripTrailingSlash(process.env.AI_SERVICE_URL),
  internalAiSecret: process.env.INTERNAL_AI_SECRET.trim(),
  cloudinary: readCloudinaryConfig(),
});

/**
 * Returns Cloudinary configuration, refreshing from `.env` in non-production
 * if credentials were added after the Node process started.
 */
export function getCloudinaryConfig() {
  const current = readCloudinaryConfig();
  if (
    env.isProduction ||
    (current.cloudName && current.apiKey && current.apiSecret)
  ) {
    return current;
  }

  try {
    if (fs.existsSync(envPath)) {
      const parsed = dotenv.parse(fs.readFileSync(envPath, 'utf8'));
      return readCloudinaryConfig(parsed);
    }
  } catch {
    // Ignore transient file read errors while .env is being saved.
  }

  return current;
}

export default env;
