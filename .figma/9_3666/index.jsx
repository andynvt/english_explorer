import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.englishExplorerAppDe}>
      <div className={styles.appLogo}>
        <div className={styles.container}>
          <img src="../image/mi9z1rp6-812ajti.svg" className={styles.icon} />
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
      <div className={styles.container7}>
        <div className={styles.container4}>
          <div className={styles.container3}>
            <img src="../image/mi9z1rp6-tpfbxbd.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container5}>
          <p className={styles.saveReview}>Save & Review</p>
          <div className={styles.paragraph}>
            <p className={styles.buildYourPersonalLea}>
              Build your personal learning journal. Save words and phrases you want
              to remember and review them anytime.
            </p>
          </div>
        </div>
        <div className={styles.container6}>
          <div className={styles.button} />
          <div className={styles.button} />
          <div className={styles.button} />
          <div className={styles.button2} />
        </div>
      </div>
      <div className={styles.button3}>
        <div className={styles.onboardingScreen}>
          <p className={styles.getStarted}>Get Started</p>
        </div>
        <img src="../image/mi9z1rp6-6k1umr1.svg" className={styles.icon3} />
      </div>
    </div>
  );
}

export default Component;
