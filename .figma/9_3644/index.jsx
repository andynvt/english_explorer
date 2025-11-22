import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container5}>
      <div className={styles.container2}>
        <div className={styles.container}>
          <img src="../image/mi9z18hw-7lezo3e.svg" className={styles.icon} />
        </div>
      </div>
      <div className={styles.container3}>
        <p className={styles.structuredLessons}>Structured Lessons</p>
        <div className={styles.paragraph}>
          <p className={styles.masterVocabularyAndS}>
            Master vocabulary and sentences through organized lessons by category.
            Practice pronunciation and track your progress.
          </p>
        </div>
      </div>
      <div className={styles.container4}>
        <div className={styles.button} />
        <div className={styles.button} />
        <div className={styles.button2} />
        <div className={styles.button} />
      </div>
    </div>
  );
}

export default Component;
