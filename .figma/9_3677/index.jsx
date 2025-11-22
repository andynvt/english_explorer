import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container5}>
      <div className={styles.container2}>
        <div className={styles.container}>
          <img src="../image/mi9z18k1-akb08zi.svg" className={styles.icon} />
        </div>
      </div>
      <div className={styles.container3}>
        <p className={styles.saveReview}>Save & Review</p>
        <div className={styles.paragraph}>
          <p className={styles.buildYourPersonalLea}>
            Build your personal learning journal. Save words and phrases you want to
            remember and review them anytime.
          </p>
        </div>
      </div>
      <div className={styles.container4}>
        <div className={styles.button} />
        <div className={styles.button} />
        <div className={styles.button} />
        <div className={styles.button2} />
      </div>
    </div>
  );
}

export default Component;
