import { Router } from 'express';
import { optionalAuth } from '../middleware/auth.js';
import { getCurriculum } from '../controllers/curriculum.controller.js';

const router = Router();

router.get('/curriculum', optionalAuth, getCurriculum);

export default router;
