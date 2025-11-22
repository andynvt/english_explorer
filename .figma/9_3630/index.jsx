import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.englishExplorerAppDe}>
      <div className={styles.container3}>
        <div className={styles.appLogo}>
          <div className={styles.container}>
            <img src="../image/mi9z1rov-rahkmwm.svg" className={styles.icon} />
          </div>
          <div className={styles.container2}>
            <div className={styles.text}>
              <p className={styles.english}>English</p>
            </div>
            <div className={styles.text2}>
              <p className={styles.explorer}>Explorer</p>
            </div>
          </div>
        </div>
        <div className={styles.button}>
          <p className={styles.skip}>Skip</p>
        </div>
      </div>
      <div className={styles.container8}>
        <div className={styles.container5}>
          <div className={styles.container4}>
            <img src="../image/mi9z1rov-2myeqy3.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container6}>
          <p className={styles.structuredLessons}>Structured Lessons</p>
          <div className={styles.paragraph}>
            <p className={styles.masterVocabularyAndS}>
              Master vocabulary and sentences through organized lessons by category.
              Practice pronunciation and track your progress.
            </p>
          </div>
        </div>
        <div className={styles.container7}>
          <div className={styles.button2} />
          <div className={styles.button2} />
          <div className={styles.button3} />
          <div className={styles.button2} />
        </div>
      </div>
      <div className={styles.button4}>
        <div className={styles.onboardingScreen}>
          <p className={styles.next}>Next</p>
        </div>
        <img src="../image/mi9z1rov-ow7k6pg.svg" className={styles.icon3} />
      </div>
    </div>
  );
}

export default Component;
