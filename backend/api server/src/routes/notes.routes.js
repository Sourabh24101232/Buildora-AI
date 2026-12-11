import { Router } from 'express';
import { optionalAuth, requireAuth } from '../middleware/auth.js';
import {
  getTopicNotes,
  resetTopicPersonalNotes,
  updateTopicPersonalNotes,
} from '../controllers/notes.controller.js';

const router = Router();

router.get('/topics/:topicId/notes', optionalAuth, getTopicNotes);
router.put('/topics/:topicId/notes', requireAuth, updateTopicPersonalNotes);
router.delete('/topics/:topicId/notes', requireAuth, resetTopicPersonalNotes);

export default router;
