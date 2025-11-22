import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container7}>
      <div className={styles.paragraph}>
        <p className={styles.cameraView}>Camera View</p>
      </div>
      <div className={styles.container5}>
        <div className={styles.container3}>
          <div className={styles.button}>
            <img src="../image/mi9z3mta-m4hem20.svg" className={styles.icon} />
          </div>
          <div className={styles.appLogo}>
            <div className={styles.container}>
              <img src="../image/mi9z3mta-ievh6wl.svg" className={styles.icon2} />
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
          <div className={styles.button2}>
            <img src="../image/mi9z3mta-vwi5lob.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container4}>
          <p className={styles.scan}>Scan</p>
          <div className={styles.button3}>
            <p className={styles.english}>Live Translate</p>
          </div>
        </div>
      </div>
      <div className={styles.button4}>
        <div className={styles.container6} />
      </div>
    </div>
  );
}

export default Component;
