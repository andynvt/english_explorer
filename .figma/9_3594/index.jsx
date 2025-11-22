import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.englishExplorerAppDe}>
      <div className={styles.container3}>
        <div className={styles.appLogo}>
          <div className={styles.container}>
            <img src="../image/mi9z1rop-eubd7ts.svg" className={styles.icon} />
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
            <img src="../image/mi9z1rop-ws1k96n.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container6}>
          <p className={styles.pointScanLearn}>Point, Scan & Learn</p>
          <div className={styles.paragraph}>
            <p className={styles.useYourCameraToIdent}>
              Use your camera to identify objects around you. Get instant
              translations and pronunciations with AR object recognition.
            </p>
          </div>
        </div>
        <div className={styles.container7}>
          <div className={styles.button2} />
          <div className={styles.button3} />
          <div className={styles.button2} />
          <div className={styles.button2} />
        </div>
      </div>
      <div className={styles.button4}>
        <div className={styles.onboardingScreen}>
          <p className={styles.next}>Next</p>
        </div>
        <img src="../image/mi9z1rop-8sl2zhg.svg" className={styles.icon3} />
      </div>
    </div>
  );
}

export default Component;
