import { Router } from 'express';
import { requireAuth } from '../middleware/auth.js';
import { getProfileSummary } from '../controllers/profile.controller.js';

const router = Router();

router.get('/profile/summary', requireAuth, getProfileSummary);

export default router;
