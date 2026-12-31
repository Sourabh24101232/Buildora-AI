export type Difficulty = 'Beginner' | 'Intermediate' | 'Advanced';

export type NoteContentFormat = 'plain' | 'markdown';

export type NoteSourceStatus = 'draft' | 'verified' | 'gfg_aligned' | 'no_gfg';

export type FeedbackCategory = 'General' | 'Bug' | 'Curriculum' | 'Feature Request';

export type FeedbackSortOption = 'newest' | 'highest' | 'liked';

export interface FeedbackQueryParams {
  rating?: number | null;
  category?: FeedbackCategory | 'All' | null;
  sort?: FeedbackSortOption;
  limit?: number;
  offset?: number;
}

export type AuditCategoryName =
  | 'Code Architecture & Syntax'
  | 'Requirements & Spec Alignment'
  | 'Best Practices & Security'
  | 'UI Precision & Accessibility';

export interface ApiErrorEnvelope {
  error: {
    code: string;
    message: string;
    details?: unknown;
  };
}

// ============================================================================
// Telemetry & Site Settings
// ============================================================================

export interface TelemetrySnapshot {
  totalBuilders: number;
  activeNow: number;
  visitorsToday: number;
}

export interface HeartbeatResponse extends TelemetrySnapshot {
  ok: boolean;
}

export interface HomeHeroSetting {
  badge: string;
  headlineMain: string;
  headlineAccent: string;
  subheadline: string;
}

export interface HomeMetricItem {
  value: string;
  label: string;
}

export interface HomeReferenceNoteSetting {
  standardTitle: string;
  standardBody: string;
}

export interface WorkspaceHeaderSetting {
  kicker: string;
  title: string;
  quote: string;
  description: string;
}

export interface AboutPillarItem {
  title: string;
  desc: string;
}

export interface AboutSocialItem {
  id?: string;
  name: string;
  handle: string;
  link: string;
  image?: string;
  imagePublicId?: string;
}

export interface AboutContentSetting {
  tag: string;
  headline: string;
  subtext: string;
  purposeTitle: string;
  purposeBody: string;
  purposeQuote: string;
  pillars: AboutPillarItem[];
  socials: AboutSocialItem[];
}

export interface ContributorItem {
  id: string;
  name: string;
  college: string;
  role: string;
  image: string;
  imagePublicId?: string;
  linkedin: string;
}

export interface MediaUploadSignatureResponse {
  cloudName: string;
  apiKey: string;
  timestamp: number;
  folder: string;
  publicId: string;
  signature: string;
  uploadUrl: string;
}

export type SiteSettingKey =
  | 'home_hero'
  | 'home_metrics'
  | 'home_reference_note'
  | 'workspace_header'
  | 'about_content'
  | 'contributors';

export interface SiteSettingsResponse {
  home_hero?: HomeHeroSetting;
  home_metrics?: HomeMetricItem[];
  home_reference_note?: HomeReferenceNoteSetting;
  workspace_header?: WorkspaceHeaderSetting;
  about_content?: AboutContentSetting;
  contributors?: ContributorItem[];
  updatedAt: string | null;
}

// ============================================================================
// Curriculum Workspace, Lazy Notes & AI Mentor
// ============================================================================

export interface CurriculumTopicMeta {
  id: string;
  title: string;
  difficulty: Difficulty;
  contentFormat?: NoteContentFormat;
  orderIndex: number;
  done: boolean;
  starred: boolean;
}

export interface CurriculumChapter {
  id: string;
  title: string;
  orderIndex: number;
  total: number;
  completed: number;
  topics: CurriculumTopicMeta[];
}

export interface ProjectSpecItem {
  id: string;
  label: string;
  orderIndex: number;
  checked: boolean;
}

export interface ProjectVariantChoice {
  id: string;
  variantKey: string;
  title: string;
  difficulty: Difficulty;
  orderIndex: number;
  expectations: ProjectSpecItem[];
}

export interface AuditCategoryScore {
  name: AuditCategoryName | string;
  score: number;
  feedback: string;
}

export interface ProjectAuditResult {
  id: string;
  stepId?: string;
  variantId: string | null;
  repoUrl: string;
  overallScore: number;
  scoreDelta: number;
  categoryScores: AuditCategoryScore[];
  tips: string[];
  summary: string;
  isShowcased: boolean;
  createdAt: string;
}

export interface ProjectAuditHistoryEntry extends ProjectAuditResult {
  variantTitle?: string;
  variantDifficulty?: Difficulty;
}

export interface ProjectAuditHistoryResponse {
  stepId: string;
  audits: ProjectAuditHistoryEntry[];
}

export interface LectureStep {
  id: string;
  title: string;
  phase: number;
  isProject: false;
  orderIndex: number;
  total: number;
  completed: number;
  chapters: CurriculumChapter[];
}

export interface ProjectStep {
  id: string;
  title: string;
  phase: number;
  isProject: true;
  orderIndex: number;
  total: number;
  completed: number;
  platformGuidance: string;
  selectedVariantId: string | null;
  repoUrl: string;
  projectLearnings: string;
  latestAudit: ProjectAuditResult | null;
  auditCount?: number;
  scoreTrail?: number[];
  choices: ProjectVariantChoice[];
}

export type CurriculumStep = LectureStep | ProjectStep;

export interface NextIncompleteTarget {
  kind: 'topic' | 'project';
  stepId: string;
  stepTitle: string;
  chapterId?: string;
  chapterTitle?: string;
  topicId?: string;
  title: string;
}

export interface CurriculumSummary {
  total: number;
  completed: number;
  progressPercentage: number;
}

export interface CurriculumResponse {
  steps: CurriculumStep[];
  summary: CurriculumSummary;
  nextIncompleteTopic: NextIncompleteTarget | null;
}

export interface TopicNotesResponse {
  topicId: string;
  title: string;
  platformNotes: string;
  contentFormat?: NoteContentFormat;
  lastVerifiedAt?: string | null;
  personalNotes: string;
  isCustomized: boolean;
  updatedAt: string | null;
  reset?: boolean;
}

export interface AskAiRequest {
  topicId: string;
  prompt: string;
}

export interface AskAiResponse {
  topicId: string;
  topicTitle: string;
  prompt: string;
  answer: string;
  model: string;
  cached: boolean;
  followUps?: string[];
}

export interface AskAiStreamDonePayload {
  model: string;
  cached: boolean;
  followUps: string[];
}

export interface AskAiStreamHandlers {
  onToken: (text: string) => void;
  onDone: (payload: AskAiStreamDonePayload) => void;
  onError: (error: { code: string; message: string }) => void;
}

// ============================================================================
// Progress, Audits & Hall of Craftsmanship
// ============================================================================

export interface TopicProgressUpdate {
  completed?: boolean;
  bookmarked?: boolean;
}

export interface TopicProgressResponse {
  topicId: string;
  done: boolean;
  starred: boolean;
  completedAt: string | null;
}

export interface SpecCheckResponse {
  specId: string;
  checked: boolean;
  updatedAt: string;
}

export interface ProjectStateUpdate {
  selectedVariantId?: string;
  repoUrl?: string;
  learnings?: string;
}

export interface ProjectStateResponse {
  stepId: string;
  selectedVariantId: string | null;
  repoUrl: string;
  projectLearnings: string;
  updatedAt: string;
}

export interface AuditProjectInput {
  repoUrl: string;
  variantId?: string;
}

export interface ShowcaseToggleResponse {
  auditId: string;
  stepId: string;
  isShowcased: boolean;
  overallScore: number;
}

export interface HallOfCraftsmanshipEntry {
  id: string;
  builder: string;
  avatarUrl: string | null;
  githubHandle: string | null;
  track: string;
  difficulty: Difficulty;
  score: number;
  repoUrl: string;
  highlight: string;
  categoryScores: AuditCategoryScore[];
  isCurrentUser: boolean;
  createdAt: string;
}

export interface HallOfCraftsmanshipResponse {
  stepId: string;
  entries: HallOfCraftsmanshipEntry[];
}

// ============================================================================
// Builder Profile & Whole-Year Heatmap
// ============================================================================

export interface HeatmapDay {
  date: string;
  count: number;
  level: 0 | 1 | 2 | 3 | 4;
}

export interface StreakSummary {
  currentStreak: number;
  longestStreak: number;
  activeVisits: number;
}

export interface ProfileProjectDossier {
  stepId: string;
  title: string;
  phase: number;
  orderIndex: number;
  status: 'Audited' | 'Pending';
  selectedTrack: {
    id: string;
    title: string;
    difficulty: Difficulty;
  } | null;
  repoUrl: string;
  learnings: string;
  overallScore: number | null;
  scoreDelta: number | null;
  isShowcased: boolean;
  auditedAt: string | null;
}

export interface ProfileFeedbackActivityItem {
  id: string;
  category: FeedbackCategory;
  rating: number;
  commentSnippet: string;
  adminLiked: boolean;
  adminLikedAt: string | null;
  adminReply: string | null;
  adminRepliedAt: string | null;
}

export interface ProfileFeedbackActivity {
  likedCount: number;
  repliedCount: number;
  items: ProfileFeedbackActivityItem[];
}

export interface ProfileSummaryResponse {
  user: {
    id: string;
    username: string;
    email: string | null;
    avatarUrl: string | null;
    githubHandle: string | null;
    role: 'student' | 'admin';
    createdAt: string;
  };
  stats: {
    totalMilestones: number;
    completedMilestones: number;
    progressPercentage: number;
    customNotesCount: number;
    averageProjectScore: number | null;
    auditedProjectsCount: number;
    totalProjectsCount: number;
  };
  streaks: StreakSummary;
  heatmap: HeatmapDay[];
  projects: ProfileProjectDossier[];
  feedbackActivity?: ProfileFeedbackActivity;
}

// ============================================================================
// Feedback & Reviews
// ============================================================================

export interface RatingDistributionItem {
  stars: number;
  count: number;
  percentage: number;
}

export interface FeedbackReply {
  id: string;
  authorName: string;
  isTeamReply: boolean;
  content: string;
  createdAt: string;
}

export interface FeedbackReview {
  id: string;
  name: string;
  role: string;
  category: FeedbackCategory;
  rating: number;
  comment: string;
  likeCount?: number;
  likedByMe?: boolean;
  adminLiked?: boolean;
  adminLikedAt?: string | null;
  adminReply?: string | null;
  adminRepliedAt?: string | null;
  replies?: FeedbackReply[];
  isOwner?: boolean;
  createdAt: string;
}

export interface FeedbackSummary {
  averageRating: number;
  totalReviews: number;
  distribution: RatingDistributionItem[];
}

export interface FeedbackPagination {
  total: number;
  limit: number;
  offset: number;
  hasMore: boolean;
}

export interface FeedbackResponse {
  summary: FeedbackSummary;
  reviews: FeedbackReview[];
  pagination?: FeedbackPagination;
}

export interface SubmitFeedbackInput {
  rating: number;
  comment: string;
  category?: FeedbackCategory;
  authorName?: string;
  authorRole?: string;
}

export interface UpdateFeedbackInput {
  rating?: number;
  comment?: string;
  category?: FeedbackCategory;
}

// ============================================================================
// Admin Console Live-Mirror CMS
// ============================================================================

export interface AdminCurriculumTopic {
  id: string;
  chapterId?: string;
  title: string;
  difficulty: Difficulty;
  platformNotes: string;
  contentFormat?: NoteContentFormat;
  aiSummary?: string;
  sourceStatus?: NoteSourceStatus;
  lastVerifiedAt?: string | null;
  orderIndex: number;
}

export interface AdminCurriculumChapter {
  id: string;
  stepId?: string;
  title: string;
  orderIndex: number;
  topics: AdminCurriculumTopic[];
}

export interface AdminProjectSpec {
  id: string;
  label: string;
  orderIndex: number;
}

export interface AdminProjectVariant {
  id: string;
  variantKey: string;
  title: string;
  difficulty: Difficulty;
  orderIndex: number;
  expectations: AdminProjectSpec[];
}

export interface AdminLectureStep {
  id: string;
  title: string;
  phase: number;
  isProject: false;
  orderIndex: number;
  chapters: AdminCurriculumChapter[];
}

export interface AdminProjectStep {
  id: string;
  title: string;
  phase: number;
  isProject: true;
  orderIndex: number;
  platformNotes: string;
  choices: AdminProjectVariant[];
}

export type AdminCurriculumStep = AdminLectureStep | AdminProjectStep;

export interface AdminCurriculumResponse {
  steps: AdminCurriculumStep[];
}

export interface ReorderCurriculumPayload {
  stepIds?: string[];
  stepId?: string;
  chapterIds?: string[];
  chapterId?: string;
  topicIds?: string[];
}
