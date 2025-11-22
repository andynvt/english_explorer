import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.appLogo}>
      <div className={styles.container}>
        <img src="../image/mi9z18i0-ba3in4v.svg" className={styles.icon} />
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
  );
}

export default Component;
