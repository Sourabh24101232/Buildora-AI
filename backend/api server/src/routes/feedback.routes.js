import { Router } from 'express';
import { optionalAuth, requireAuth } from '../middleware/auth.js';
import {
  deleteOwnFeedback,
  getFeedback,
  submitFeedback,
  updateOwnFeedback,
} from '../controllers/feedback.controller.js';

const router = Router();

router.get('/feedback', optionalAuth, getFeedback);
router.post('/feedback', requireAuth, submitFeedback);
router.patch('/feedback/:feedbackId', requireAuth, updateOwnFeedback);
router.delete('/feedback/:feedbackId', requireAuth, deleteOwnFeedback);

export default router;
