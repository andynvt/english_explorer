import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container5}>
      <div className={styles.container2}>
        <div className={styles.container}>
          <img src="../image/mi9z18g7-24y7qr4.svg" className={styles.icon} />
        </div>
      </div>
      <div className={styles.container3}>
        <p className={styles.pointScanLearn}>Point, Scan & Learn</p>
        <div className={styles.paragraph}>
          <p className={styles.useYourCameraToIdent}>
            Use your camera to identify objects around you. Get instant translations
            and pronunciations with AR object recognition.
          </p>
        </div>
      </div>
      <div className={styles.container4}>
        <div className={styles.button} />
        <div className={styles.button2} />
        <div className={styles.button} />
        <div className={styles.button} />
      </div>
    </div>
  );
}

export default Component;
