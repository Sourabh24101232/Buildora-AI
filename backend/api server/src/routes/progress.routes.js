import { Router } from 'express';
import { requireAuth } from '../middleware/auth.js';
import {
  updateProjectState,
  updateSpecCheck,
  updateTopicProgress,
} from '../controllers/progress.controller.js';

const router = Router();

router.patch('/progress/topics/:topicId', requireAuth, updateTopicProgress);
router.patch('/progress/specs/:specId', requireAuth, updateSpecCheck);
router.patch('/projects/:stepId/state', requireAuth, updateProjectState);

export default router;
