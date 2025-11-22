import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container10}>
      <div className={styles.container5}>
        <div className={styles.container3}>
          <div className={styles.button}>
            <img src="../image/mi9z3mp8-l0io9bf.svg" className={styles.icon} />
          </div>
          <div className={styles.appLogo}>
            <div className={styles.container}>
              <img src="../image/mi9z3mp8-6l0yyb6.svg" className={styles.icon2} />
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
            <img src="../image/mi9z3mp8-cuojtcf.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container4}>
          <div className={styles.button3}>
            <p className={styles.english}>Scan</p>
          </div>
          <p className={styles.liveTranslate}>Live Translate</p>
        </div>
      </div>
      <div className={styles.container6}>
        <p className={styles.coffeeCup}>Coffee Cup</p>
      </div>
      <div className={styles.container7}>
        <p className={styles.coffeeCup}>Laptop</p>
      </div>
      <div className={styles.paragraph}>
        <p className={styles.cameraView}>Camera View</p>
      </div>
      <div className={styles.container8}>
        <p className={styles.coffeeCup}>Notebook</p>
      </div>
      <div className={styles.button4}>
        <div className={styles.container9} />
      </div>
    </div>
  );
}

export default Component;
