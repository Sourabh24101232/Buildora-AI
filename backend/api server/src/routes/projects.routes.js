import { Router } from 'express';
import rateLimit from 'express-rate-limit';
import { optionalAuth, requireAuth } from '../middleware/auth.js';
import {
  auditProjectRepo,
  getHallOfCraftsmanship,
  getProjectAuditHistory,
  toggleShowcaseProject,
} from '../controllers/projects.controller.js';

const router = Router();

const projectAuditLimiter = rateLimit({
  windowMs: 60 * 1000,
  max: 10,
  standardHeaders: 'draft-7',
  legacyHeaders: false,
  keyGenerator: (req) => (req.user?.id ? `user:${req.user.id}` : req.ip),
  handler: (_req, res) => {
    res.status(429).json({
      error: {
        code: 'RATE_LIMITED',
        message: 'Too many repository audit requests. Please wait a minute before auditing again.',
      },
    });
  },
});

router.get('/projects/:stepId/audits', requireAuth, getProjectAuditHistory);
router.post('/projects/:stepId/audit', requireAuth, projectAuditLimiter, auditProjectRepo);
router.patch('/projects/:stepId/showcase', requireAuth, toggleShowcaseProject);
router.get('/projects/:stepId/hall-of-craftsmanship', optionalAuth, getHallOfCraftsmanship);

export default router;
