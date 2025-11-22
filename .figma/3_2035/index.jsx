import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.englishExplorerAppDe}>
      <div className={styles.container4}>
        <div className={styles.appLogo}>
          <div className={styles.container}>
            <img src="../image/mi9ytaz0-s46anho.svg" className={styles.icon} />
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
        <div className={styles.container3}>
          <p className={styles.welcomeBack}>Welcome Back!</p>
          <div className={styles.paragraph}>
            <p className={styles.logInToContinueYourL}>
              Log in to continue your learning journey
            </p>
          </div>
        </div>
      </div>
      <div className={styles.form}>
        <div className={styles.container5}>
          <div className={styles.label}>
            <p className={styles.email}>Email</p>
          </div>
          <div className={styles.input}>
            <p className={styles.yourEmailExampleCom}>your.email@example.com</p>
            <img src="../image/mi9ytaz0-sxobd12.svg" className={styles.icon2} />
          </div>
        </div>
        <div className={styles.container6}>
          <div className={styles.label2}>
            <p className={styles.email}>Password</p>
          </div>
          <div className={styles.input2}>
            <p className={styles.yourEmailExampleCom}>Enter your password</p>
            <img src="../image/mi9ytaz0-iilaku0.svg" className={styles.icon2} />
            <img src="../image/mi9ytaz0-nnm1xal.svg" className={styles.icon3} />
          </div>
        </div>
        <div className={styles.button}>
          <p className={styles.forgotPassword}>Forgot Password?</p>
        </div>
        <div className={styles.button2}>
          <p className={styles.logIn}>Log In</p>
        </div>
        <div className={styles.container8}>
          <div className={styles.container7} />
          <div className={styles.text3}>
            <p className={styles.orContinueWith}>or continue with</p>
          </div>
          <div className={styles.container7} />
        </div>
        <div className={styles.container9}>
          <div className={styles.button3}>
            <img src="../image/mi9ytaz0-wbzkjyz.svg" className={styles.icon4} />
            <div className={styles.text4}>
              <p className={styles.google}>Google</p>
            </div>
          </div>
          <div className={styles.button4}>
            <img src="../image/mi9ytaz0-129tcrh.svg" className={styles.icon4} />
            <div className={styles.text5}>
              <p className={styles.google}>Facebook</p>
            </div>
          </div>
        </div>
        <div className={styles.paragraph2}>
          <p className={styles.donTHaveAnAccount}>Don't have an account?</p>
          <div className={styles.button5}>
            <p className={styles.signUp}>Sign Up</p>
          </div>
        </div>
      </div>
    </div>
  );
}

export default Component;
