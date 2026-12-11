import { Router } from 'express';
import { optionalAuth } from '../middleware/auth.js';
import {
  getSiteSettings,
  getTelemetry,
  recordHeartbeat,
} from '../controllers/telemetry.controller.js';

const router = Router();

router.get('/telemetry', getTelemetry);
router.post('/telemetry/heartbeat', optionalAuth, recordHeartbeat);
router.get('/site-settings', getSiteSettings);

export default router;
