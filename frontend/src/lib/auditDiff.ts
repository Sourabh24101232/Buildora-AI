const STOPWORDS = new Set([
  'a', 'an', 'the', 'and', 'or', 'but', 'for', 'to', 'of', 'in', 'on', 'at', 'by',
  'with', 'from', 'as', 'is', 'are', 'be', 'being', 'been', 'this', 'that', 'these',
  'those', 'it', 'its', 'your', 'you', 'should', 'could', 'would', 'consider', 'add',
  'use', 'using', 'make', 'ensure', 'also', 'more', 'better', 'proper', 'properly',
  'into', 'all', 'each', 'any', 'via', 'can', 'will',
]);

const JACCARD_MATCH_THRESHOLD = 0.45;

export interface AuditTipsDiff {
  likelyAddressed: string[];
  stillFlagged: string[];
  newTips: string[];
}

function normalizeTipText(tip: string): string {
  return tip
    .toLowerCase()
    .replace(/[^a-z0-9\s]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

function tokenizeTip(tip: string): Set<string> {
  const words = normalizeTipText(tip).split(' ').filter(Boolean);
  const filtered = words.filter((w) => w.length > 2 && !STOPWORDS.has(w));
  return new Set(filtered.length > 0 ? filtered : words);
}

function jaccardSimilarity(a: Set<string>, b: Set<string>): number {
  if (a.size === 0 || b.size === 0) return 0;
  let intersection = 0;
  for (const token of a) {
    if (b.has(token)) intersection += 1;
  }
  const union = a.size + b.size - intersection;
  return union === 0 ? 0 : intersection / union;
}

/**
 * Compares tips between consecutive AI audit runs using exact normalized matching
 * followed by greedy 1-to-1 token Jaccard similarity to classify each tip as
 * likely addressed, still flagged, or newly flagged.
 */
export function diffAuditTips(prevTips: string[], currTips: string[]): AuditTipsDiff {
  const cleanPrev = prevTips.map((t) => t.trim()).filter(Boolean);
  const cleanCurr = currTips.map((t) => t.trim()).filter(Boolean);

  const prevNorms = cleanPrev.map(normalizeTipText);
  const currNorms = cleanCurr.map(normalizeTipText);
  const prevTokens = cleanPrev.map(tokenizeTip);
  const currTokens = cleanCurr.map(tokenizeTip);

  const matchedPrev = new Set<number>();
  const matchedCurr = new Set<number>();

  // Pass 1: exact normalized matches
  for (let i = 0; i < cleanPrev.length; i += 1) {
    for (let j = 0; j < cleanCurr.length; j += 1) {
      if (matchedCurr.has(j)) continue;
      if (prevNorms[i] && prevNorms[i] === currNorms[j]) {
        matchedPrev.add(i);
        matchedCurr.add(j);
        break;
      }
    }
  }

  // Pass 2: greedy best fuzzy match by token overlap
  const candidates: Array<{ i: number; j: number; score: number }> = [];
  for (let i = 0; i < cleanPrev.length; i += 1) {
    if (matchedPrev.has(i)) continue;
    for (let j = 0; j < cleanCurr.length; j += 1) {
      if (matchedCurr.has(j)) continue;
      const score = jaccardSimilarity(prevTokens[i], currTokens[j]);
      if (score >= JACCARD_MATCH_THRESHOLD) {
        candidates.push({ i, j, score });
      }
    }
  }
  candidates.sort((a, b) => b.score - a.score);

  for (const pair of candidates) {
    if (matchedPrev.has(pair.i) || matchedCurr.has(pair.j)) continue;
    matchedPrev.add(pair.i);
    matchedCurr.add(pair.j);
  }

  const likelyAddressed = cleanPrev.filter((_, i) => !matchedPrev.has(i));
  const stillFlagged = cleanCurr.filter((_, j) => matchedCurr.has(j));
  const newTips = cleanCurr.filter((_, j) => !matchedCurr.has(j));

  return { likelyAddressed, stillFlagged, newTips };
}
