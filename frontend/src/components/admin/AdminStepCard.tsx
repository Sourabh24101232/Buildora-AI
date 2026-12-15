'use client';

import type { DragEvent, ReactNode } from 'react';
import {
  ChevronDown,
  Eye,
  GitBranch,
  GripVertical,
  Plus,
  Save,
  Trash2,
  X,
} from 'lucide-react';
import { EditableText } from '@/components/admin/EditableText';
import type { AdminCurriculumStep } from '@/types/buildora';

interface AdminStepCardProps {
  step: AdminCurriculumStep;
  stepIndex: number;
  isExpanded: boolean;
  isDirty: boolean;
  isDragging?: boolean;
  isInsertPopoverOpen: boolean;
  mutating?: boolean;
  onToggleExpand: () => void;
  onUpdateStepTitle: (nextTitle: string) => void;
  onSaveStep: () => void;
  onRequestDeleteStep: () => void;
  onPreviewStudentStep?: () => void;
  onOpenInsertPopover: () => void;
  onCloseInsertPopover: () => void;
  onInsertStepAfter: (isProject: boolean) => void;
  onDragStart: () => void;
  onDrop: () => void;
  onDragEnd: () => void;
  children?: ReactNode;
}

/**
 * Admin Curriculum Step Accordion card with six-dot drag handle (⋮⋮), amber Unsaved
 * dirty-step indicator, per-step Save CTA, Preview hook, Delete icon, and bottom-right + popover.
 */
export function AdminStepCard({
  step,
  isExpanded,
  isDirty,
  isDragging = false,
  isInsertPopoverOpen,
  mutating = false,
  onToggleExpand,
  onUpdateStepTitle,
  onSaveStep,
  onRequestDeleteStep,
  onPreviewStudentStep,
  onOpenInsertPopover,
  onCloseInsertPopover,
  onInsertStepAfter,
  onDragStart,
  onDrop,
  onDragEnd,
  children,
}: AdminStepCardProps) {
  const handleDragStart = (event: DragEvent<HTMLDivElement>) => {
    event.dataTransfer.effectAllowed = 'move';
    onDragStart();
  };

  const handleDragOver = (event: DragEvent<HTMLDivElement>) => {
    event.preventDefault();
  };

  const handleDrop = (event: DragEvent<HTMLDivElement>) => {
    event.preventDefault();
    onDrop();
  };

  return (
    <div
      draggable
      onDragStart={handleDragStart}
      onDragOver={handleDragOver}
      onDrop={handleDrop}
      onDragEnd={onDragEnd}
      className={`space-y-2 transition-opacity ${isDragging ? 'opacity-50' : ''}`}
    >
      <article
        className={`bg-bg-surface border ${
          isDirty
            ? 'border-status-amber/70'
            : step.isProject
              ? 'border-border-gold'
              : 'border-border-subtle'
        } shadow-sm rounded-sm overflow-hidden transition-colors`}
      >
        <div
          role="button"
          tabIndex={0}
          onClick={onToggleExpand}
          onKeyDown={(event) => {
            if (event.key === 'Enter' || event.key === ' ') {
              event.preventDefault();
              onToggleExpand();
            }
          }}
          aria-expanded={isExpanded}
          className={`w-full flex flex-col sm:flex-row sm:items-center justify-between p-4 sm:p-5 gap-3 border-t-4 ${
            step.isProject ? 'border-t-accent-gold' : 'border-t-text-muted'
          } hover:bg-bg-elevated/40 transition-colors text-left cursor-pointer`}
        >
          <div className="flex items-center gap-2.5 sm:gap-3 flex-wrap min-w-0">
            <span
              onClick={(event) => event.stopPropagation()}
              title="Drag to reorder step"
              aria-label={`Drag ${step.title}`}
              className="text-text-muted hover:text-accent-gold cursor-grab active:cursor-grabbing shrink-0"
            >
              <GripVertical className="w-4 h-4" />
            </span>

            <span className="font-serif text-base sm:text-lg text-text-primary font-medium min-w-0">
              <EditableText value={step.title} onSave={onUpdateStepTitle} />
            </span>

            {step.isProject && (
              <span className="text-[9px] uppercase tracking-widest text-accent-gold bg-accent-gold-tint px-2.5 py-0.5 rounded border border-border-gold font-semibold inline-flex items-center gap-1.5 shrink-0">
                <GitBranch className="w-3 h-3" /> Project Milestone
              </span>
            )}

            {isDirty && (
              <span className="text-[9px] uppercase tracking-wider text-status-amber bg-status-amber/15 border border-status-amber/45 px-2 py-0.5 rounded font-semibold shrink-0">
                Unsaved
              </span>
            )}
          </div>

          {/* Right Controls: Preview as Student, Save, Delete, Chevron */}
          <div
            className="flex items-center gap-2.5 self-end sm:self-center shrink-0"
            onClick={(event) => event.stopPropagation()}
          >
            <button
              type="button"
              onClick={onPreviewStudentStep}
              disabled={!onPreviewStudentStep}
              title="Preview as Student"
              aria-label={`Preview ${step.title} as student`}
              className="p-2 rounded-sm border border-border-subtle hover:border-border-gold text-text-muted hover:text-accent-gold transition-all cursor-pointer disabled:opacity-40 disabled:cursor-not-allowed"
            >
              <Eye className="w-3.5 h-3.5" />
            </button>

            <button
              type="button"
              disabled={mutating}
              onClick={onSaveStep}
              title="Save & Sync Step to User Side"
              className={`px-3 py-1.5 text-[10px] uppercase tracking-wider rounded-sm inline-flex items-center gap-1.5 transition-all cursor-pointer disabled:opacity-60 ${
                isDirty
                  ? 'bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] font-semibold'
                  : 'border border-border-subtle bg-bg-elevated text-text-secondary hover:border-border-gold hover:text-text-primary'
              }`}
            >
              <Save className="w-3 h-3" />
              <span>Save</span>
            </button>

            <button
              type="button"
              onClick={onRequestDeleteStep}
              title="Delete Step"
              aria-label={`Delete ${step.title}`}
              className="p-2 rounded-sm border border-rose-900/50 bg-rose-950/30 text-status-rose hover:bg-rose-600 hover:text-white transition-all cursor-pointer"
            >
              <Trash2 className="w-3.5 h-3.5" />
            </button>

            <button
              type="button"
              onClick={onToggleExpand}
              aria-label={isExpanded ? 'Collapse step' : 'Expand step'}
              className="p-1 text-text-muted cursor-pointer"
            >
              <ChevronDown
                className={`w-5 h-5 transition-transform duration-200 ${
                  isExpanded ? 'rotate-180' : ''
                }`}
              />
            </button>
          </div>
        </div>

        {isExpanded && (
          <div className="border-t border-border-subtle bg-bg-elevated/40 p-4 sm:p-6 space-y-4">
            {children}
          </div>
        )}
      </article>

      {/* Bottom-Right + After Each Step Card */}
      <div className="flex justify-end">
        {isInsertPopoverOpen ? (
          <div className="inline-flex flex-wrap items-center gap-2 bg-bg-surface border border-border-gold px-2.5 sm:px-3 py-1 rounded-sm shadow-md">
            <button
              type="button"
              disabled={mutating}
              onClick={() => onInsertStepAfter(false)}
              className="border border-border-subtle hover:border-border-gold bg-bg-elevated text-text-primary px-2.5 py-1 text-[10px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 cursor-pointer"
            >
              <Plus className="w-3 h-3 text-accent-gold" /> Lecture Step
            </button>
            <button
              type="button"
              disabled={mutating}
              onClick={() => onInsertStepAfter(true)}
              className="bg-accent-gold hover:bg-accent-gold-hover text-[#0A0A0B] px-2.5 py-1 text-[10px] uppercase tracking-wider rounded-sm font-semibold inline-flex items-center gap-1 cursor-pointer"
            >
              <Plus className="w-3 h-3" /> Project Step
            </button>
            <button
              type="button"
              onClick={onCloseInsertPopover}
              aria-label="Close insert popover"
              className="p-1 text-text-muted hover:text-status-rose cursor-pointer"
            >
              <X className="w-3.5 h-3.5" />
            </button>
          </div>
        ) : (
          <button
            type="button"
            disabled={mutating}
            onClick={onOpenInsertPopover}
            title={`Insert New Step After "${step.title}"`}
            aria-label={`Insert step after ${step.title}`}
            className="w-7 h-7 rounded-sm border border-border-gold bg-bg-surface text-accent-gold hover:bg-accent-gold hover:text-[#0A0A0B] flex items-center justify-center transition-all shadow-2xs cursor-pointer"
          >
            <Plus className="w-4 h-4" />
          </button>
        )}
      </div>
    </div>
  );
}
