import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.button}>
      <div className={styles.onboardingScreen}>
        <p className={styles.getStarted}>Get Started</p>
      </div>
      <img src="../image/mi9z18jr-basr15p.svg" className={styles.icon} />
    </div>
  );
}

export default Component;
