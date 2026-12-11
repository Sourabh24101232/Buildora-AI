import { Router } from 'express';
import { requireAuth } from '../middleware/auth.js';
import { getFeedback, submitFeedback } from '../controllers/feedback.controller.js';

const router = Router();

router.get('/feedback', getFeedback);
router.post('/feedback', requireAuth, submitFeedback);

export default router;
