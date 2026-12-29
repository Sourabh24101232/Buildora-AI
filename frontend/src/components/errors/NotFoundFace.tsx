/*
 * From Uiverse.io by preet_7613 - https://uiverse.io/preet_7613/new-cougar-63
 * MIT License, Copyright (c) preet_7613 (Preet)
 */

import styles from './NotFoundFace.module.css';

interface NotFoundFaceProps {
  className?: string;
}

/** Animated SVG 404 character where the digits form a blinking, glancing sad face. */
export function NotFoundFace({ className }: NotFoundFaceProps) {
  const containerClassName = className ? `${styles.container} ${className}` : styles.container;

  return (
    <div className={containerClassName}>
      <svg
        className={styles.face}
        viewBox="0 0 320 380"
        role="img"
        aria-label="Animated 404 sad face"
      >
        <g
          fill="none"
          stroke="currentColor"
          strokeLinecap="round"
          strokeLinejoin="round"
          strokeWidth="25"
        >
          <g className={styles.eyes} transform="translate(0,112.5)">
            <g transform="translate(15,0)">
              <polyline className={styles.eyeLid} points="37,0 0,120 75,120" />
              <polyline
                className={styles.pupil}
                points="55,120 55,155"
                strokeDasharray="35 35"
              />
            </g>
            <g transform="translate(230,0)">
              <polyline className={styles.eyeLid} points="37,0 0,120 75,120" />
              <polyline
                className={styles.pupil}
                points="55,120 55,155"
                strokeDasharray="35 35"
              />
            </g>
          </g>
          <rect
            className={styles.nose}
            x="132.5"
            y="112.5"
            width="55"
            height="155"
            rx="4"
            ry="4"
          />
          <g transform="translate(65,334)" strokeDasharray="102 102">
            <path className={styles.mouthLeft} d="M 0 30 C 0 30 40 0 95 0" />
            <path className={styles.mouthRight} d="M 95 0 C 150 0 190 30 190 30" />
          </g>
        </g>
      </svg>
    </div>
  );
}
