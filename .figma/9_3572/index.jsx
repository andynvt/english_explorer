import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container5}>
      <div className={styles.container2}>
        <div className={styles.container}>
          <img src="../image/mi9z18ec-y9dnbmp.svg" className={styles.icon} />
        </div>
      </div>
      <div className={styles.container3}>
        <p className={styles.learnEnglishAnywhere}>Learn English Anywhere</p>
        <div className={styles.paragraph}>
          <p className={styles.discoverVocabularyAn}>
            Discover vocabulary and phrases based on your location. Whether you're
            at a cafe, park, or market, learn relevant words in context.
          </p>
        </div>
      </div>
      <div className={styles.container4}>
        <div className={styles.button} />
        <div className={styles.button2} />
        <div className={styles.button2} />
        <div className={styles.button2} />
      </div>
    </div>
  );
}

export default Component;
