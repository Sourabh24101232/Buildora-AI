'use client';

import { AlertTriangle, Trash2 } from 'lucide-react';

export type DeleteTargetType =
  | 'step'
  | 'chapter'
  | 'topic'
  | 'spec'
  | 'contributor'
  | 'channel'
  | 'feedback'
  | 'feedbackReply';

export interface DeleteConfirmTarget {
  id: string;
  type: DeleteTargetType;
  label: string;
  parentId?: string;
}

interface ConfirmDeleteModalProps {
  target: DeleteConfirmTarget | null;
  isDeleting?: boolean;
  onCancel: () => void;
  onConfirm: () => Promise<void> | void;
}

const TARGET_HEADINGS: Record<DeleteTargetType, string> = {
  step: 'Delete Curriculum Step?',
  chapter: 'Delete Lecture?',
  topic: 'Delete Lecture Topic?',
  spec: 'Delete Project Spec?',
  contributor: 'Delete Contributor?',
  channel: 'Delete Community Channel?',
  feedback: 'Delete Builder Review?',
  feedbackReply: 'Delete Reply?',
};

/**
 * Rose-bordered 1-click confirmation dialog used across Steps, Lectures, Topics,
 * Project Specs, and Contributors before executing irreversible DELETE mutations.
 */
export function ConfirmDeleteModal({
  target,
  isDeleting = false,
  onCancel,
  onConfirm,
}: ConfirmDeleteModalProps) {
  if (!target) {
    return null;
  }

  return (
    <div
      className="fixed inset-0 z-50 bg-[#0A0A0B]/85 flex items-center justify-center p-4"
      role="dialog"
      aria-modal="true"
      aria-labelledby="confirm-delete-title"
      onClick={onCancel}
    >
      <div
        onClick={(event) => event.stopPropagation()}
        className="w-full max-w-md bg-bg-surface border border-rose-800/70 p-7 rounded-sm shadow-2xl space-y-5"
      >
        <div className="flex items-start gap-4">
          <div className="w-10 h-10 rounded-sm bg-rose-950/80 border border-rose-700/70 flex items-center justify-center text-rose-400 shrink-0">
            <AlertTriangle className="w-5 h-5" />
          </div>

          <div className="min-w-0">
            <span className="text-[10px] uppercase tracking-widest text-rose-400 font-semibold block mb-1">
              Confirm Permanent Deletion
            </span>
            <h3
              id="confirm-delete-title"
              className="font-serif text-xl text-text-primary"
            >
              {TARGET_HEADINGS[target.type]}
            </h3>
            <p className="text-xs text-text-muted font-light mt-2 leading-relaxed">
              Are you sure you want to remove{' '}
              <strong className="text-text-primary font-medium">
                &ldquo;{target.label}&rdquo;
              </strong>
              ? This action cannot be undone.
            </p>
          </div>
        </div>

        <div className="flex justify-end gap-3 pt-2 border-t border-border-subtle">
          <button
            type="button"
            disabled={isDeleting}
            onClick={onCancel}
            className="border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary px-4 py-2 text-xs uppercase tracking-wider rounded-sm transition-colors disabled:opacity-50 cursor-pointer"
          >
            Cancel
          </button>

          <button
            type="button"
            disabled={isDeleting}
            onClick={() => void onConfirm()}
            className="bg-rose-600 hover:bg-rose-500 text-white px-5 py-2 text-xs uppercase tracking-wider font-semibold rounded-sm inline-flex items-center gap-1.5 transition-colors disabled:opacity-60 cursor-pointer"
          >
            <Trash2 className="w-3.5 h-3.5" />
            <span>{isDeleting ? 'Deleting...' : 'Yes, Delete'}</span>
          </button>
        </div>
      </div>
    </div>
  );
}
