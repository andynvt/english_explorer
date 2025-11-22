import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.container3}>
      <div className={styles.appLogo}>
        <div className={styles.container}>
          <img src="../image/mi9z18by-k3qyow3.svg" className={styles.icon} />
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
  );
}

export default Component;
