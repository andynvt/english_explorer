import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.button}>
      <div className={styles.onboardingScreen}>
        <p className={styles.next}>Next</p>
      </div>
      <img src="../image/mi9z18eo-wl9mi3t.svg" className={styles.icon} />
    </div>
  );
}

export default Component;
