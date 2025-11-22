import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.englishExplorerAppDe}>
      <div className={styles.container3}>
        <div className={styles.appLogo}>
          <div className={styles.container}>
            <img src="../image/mi9z1rl1-a3tdk83.svg" className={styles.icon} />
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
            <img src="../image/mi9z1rl1-dbavn3s.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container6}>
          <p className={styles.learnEnglishAnywhere}>Learn English Anywhere</p>
          <div className={styles.paragraph}>
            <p className={styles.discoverVocabularyAn}>
              Discover vocabulary and phrases based on your location. Whether you're
              at a cafe, park, or market, learn relevant words in context.
            </p>
          </div>
        </div>
        <div className={styles.container7}>
          <div className={styles.button2} />
          <div className={styles.button3} />
          <div className={styles.button3} />
          <div className={styles.button3} />
        </div>
      </div>
      <div className={styles.button4}>
        <div className={styles.onboardingScreen}>
          <p className={styles.next}>Next</p>
        </div>
        <img src="../image/mi9z1rl1-diwdrfn.svg" className={styles.icon3} />
      </div>
    </div>
  );
}

export default Component;
