import { Router } from 'express';
import { requireAdmin, requireAuth } from '../middleware/auth.js';
import {
  createChapter,
  createSpec,
  createStep,
  createTopic,
  deleteChapter,
  deleteFeedback,
  deleteFeedbackReply,
  deleteFeedbackReplyById,
  deleteMediaAsset,
  deleteSpec,
  deleteStep,
  deleteTopic,
  getAdminCurriculum,
  getAdminFeedback,
  getMediaUploadSignature,
  renumberSteps,
  reorderCurriculum,
  setFeedbackLike,
  updateChapter,
  updateSiteSettings,
  updateSpec,
  updateStep,
  updateTopic,
  updateVariant,
  upsertFeedbackReply,
} from '../controllers/admin.controller.js';

const router = Router();

router.use(requireAuth, requireAdmin);

router.get('/curriculum', getAdminCurriculum);

router.post('/steps', createStep);
router.post('/steps/renumber', renumberSteps);
router.patch('/steps/:stepId', updateStep);
router.delete('/steps/:stepId', deleteStep);

router.post('/steps/:stepId/chapters', createChapter);
router.patch('/chapters/:chapterId', updateChapter);
router.delete('/chapters/:chapterId', deleteChapter);

router.post('/chapters/:chapterId/topics', createTopic);
router.patch('/topics/:topicId', updateTopic);
router.delete('/topics/:topicId', deleteTopic);

router.patch('/variants/:variantId', updateVariant);
router.post('/variants/:variantId/specs', createSpec);
router.patch('/specs/:specId', updateSpec);
router.delete('/specs/:specId', deleteSpec);

router.patch('/reorder', reorderCurriculum);
router.put('/site-settings', updateSiteSettings);
router.post('/media/signature', getMediaUploadSignature);
router.delete('/media', deleteMediaAsset);
router.get('/feedback', getAdminFeedback);
router.patch('/feedback/:feedbackId/like', setFeedbackLike);
router.put('/feedback/:feedbackId/reply', upsertFeedbackReply);
router.delete('/feedback/:feedbackId/reply', deleteFeedbackReply);
router.delete('/feedback/:feedbackId/replies/:replyId', deleteFeedbackReplyById);
router.delete('/feedback/:feedbackId', deleteFeedback);

export default router;
