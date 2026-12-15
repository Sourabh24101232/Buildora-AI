import crypto from 'node:crypto';
import { v2 as cloudinary } from 'cloudinary';
import { getCloudinaryConfig } from '../config/env.js';
import { AppError } from '../middleware/errorHandler.js';

function isCloudinaryConfigured(cfg) {
  return Boolean(cfg.cloudName && cfg.apiKey && cfg.apiSecret);
}

function ensureCloudinaryConfigured() {
  const cfg = getCloudinaryConfig();
  if (!isCloudinaryConfigured(cfg)) {
    throw new AppError(
      503,
      'CLOUDINARY_NOT_CONFIGURED',
      'Cloudinary credentials are not configured on the API server.'
    );
  }

  cloudinary.config({
    cloud_name: cfg.cloudName,
    api_key: cfg.apiKey,
    api_secret: cfg.apiSecret,
    secure: true,
  });

  return cfg;
}

/**
 * Generates a short-lived signed upload payload so the Admin UI can upload
 * contributor images directly to Cloudinary without routing binary bytes through Express.
 */
export function createContributorUploadSignature(contributorId) {
  const cfg = ensureCloudinaryConfigured();

  const safeId =
    String(contributorId || 'member')
      .replace(/[^a-zA-Z0-9_-]/g, '')
      .slice(0, 64) || 'member';
  const folder = cfg.folder;
  const publicId = `${safeId}-${crypto.randomUUID().slice(0, 8)}`;
  const timestamp = Math.floor(Date.now() / 1000);

  const signature = cloudinary.utils.api_sign_request(
    {
      folder,
      public_id: publicId,
      timestamp,
    },
    cfg.apiSecret
  );

  return {
    cloudName: cfg.cloudName,
    apiKey: cfg.apiKey,
    timestamp,
    folder,
    publicId,
    signature,
    uploadUrl: `https://api.cloudinary.com/v1_1/${cfg.cloudName}/image/upload`,
  };
}

/**
 * Deletes an uploaded contributor image from Cloudinary when replaced or removed.
 */
export async function deleteCloudinaryAsset(publicId) {
  if (typeof publicId !== 'string' || !publicId.trim()) {
    throw new AppError(400, 'VALIDATION_ERROR', 'publicId is required.');
  }

  const cfg = getCloudinaryConfig();
  const trimmed = publicId.trim();
  const allowedPrefix = `${cfg.folder}/`;
  if (!trimmed.startsWith(allowedPrefix)) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `publicId must belong to the "${cfg.folder}" folder.`
    );
  }

  if (!isCloudinaryConfigured(cfg)) {
    return { deleted: false, skipped: true };
  }

  ensureCloudinaryConfigured();
  const result = await cloudinary.uploader.destroy(trimmed, {
    resource_type: 'image',
    invalidate: true,
  });

  return {
    deleted: result?.result === 'ok',
    result: result?.result || 'unknown',
  };
}
