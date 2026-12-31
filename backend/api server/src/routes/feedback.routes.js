import { Router } from 'express';
import { optionalAuth, requireAuth } from '../middleware/auth.js';
import {
  createFeedbackReply,
  deleteOwnFeedback,
  getFeedback,
  submitFeedback,
  toggleFeedbackLike,
  updateOwnFeedback,
} from '../controllers/feedback.controller.js';

const router = Router();

router.get('/feedback', optionalAuth, getFeedback);
router.post('/feedback', requireAuth, submitFeedback);
router.patch('/feedback/:feedbackId', requireAuth, updateOwnFeedback);
router.delete('/feedback/:feedbackId', requireAuth, deleteOwnFeedback);
router.patch('/feedback/:feedbackId/like', requireAuth, toggleFeedbackLike);
router.post('/feedback/:feedbackId/replies', requireAuth, createFeedbackReply);

export default router;
