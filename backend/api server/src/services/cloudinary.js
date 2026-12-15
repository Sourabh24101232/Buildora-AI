import crypto from 'node:crypto';
import { v2 as cloudinary } from 'cloudinary';
import env from '../config/env.js';
import { AppError } from '../middleware/errorHandler.js';

function isCloudinaryConfigured() {
  return Boolean(
    env.cloudinary.cloudName && env.cloudinary.apiKey && env.cloudinary.apiSecret
  );
}

function ensureCloudinaryConfigured() {
  if (!isCloudinaryConfigured()) {
    throw new AppError(
      503,
      'CLOUDINARY_NOT_CONFIGURED',
      'Cloudinary credentials are not configured on the API server.'
    );
  }

  cloudinary.config({
    cloud_name: env.cloudinary.cloudName,
    api_key: env.cloudinary.apiKey,
    api_secret: env.cloudinary.apiSecret,
    secure: true,
  });
}

/**
 * Generates a short-lived signed upload payload so the Admin UI can upload
 * contributor images directly to Cloudinary without routing binary bytes through Express.
 */
export function createContributorUploadSignature(contributorId) {
  ensureCloudinaryConfigured();

  const safeId =
    String(contributorId || 'member')
      .replace(/[^a-zA-Z0-9_-]/g, '')
      .slice(0, 64) || 'member';
  const folder = env.cloudinary.folder;
  const publicId = `${safeId}-${crypto.randomUUID().slice(0, 8)}`;
  const timestamp = Math.floor(Date.now() / 1000);

  const signature = cloudinary.utils.api_sign_request(
    {
      folder,
      public_id: publicId,
      timestamp,
    },
    env.cloudinary.apiSecret
  );

  return {
    cloudName: env.cloudinary.cloudName,
    apiKey: env.cloudinary.apiKey,
    timestamp,
    folder,
    publicId,
    signature,
    uploadUrl: `https://api.cloudinary.com/v1_1/${env.cloudinary.cloudName}/image/upload`,
  };
}

/**
 * Deletes an uploaded contributor image from Cloudinary when replaced or removed.
 */
export async function deleteCloudinaryAsset(publicId) {
  if (typeof publicId !== 'string' || !publicId.trim()) {
    throw new AppError(400, 'VALIDATION_ERROR', 'publicId is required.');
  }

  const trimmed = publicId.trim();
  const allowedPrefix = `${env.cloudinary.folder}/`;
  if (!trimmed.startsWith(allowedPrefix)) {
    throw new AppError(
      400,
      'VALIDATION_ERROR',
      `publicId must belong to the "${env.cloudinary.folder}" folder.`
    );
  }

  if (!isCloudinaryConfigured()) {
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
