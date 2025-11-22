import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.englishExplorerAppDe}>
      <div className={styles.signUpPage}>
        <div className={styles.container4}>
          <div className={styles.appLogo}>
            <div className={styles.container}>
              <img src="../image/mia0crbt-azlqngm.svg" className={styles.icon} />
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
            <p className={styles.startLearningToday}>Start Learning Today</p>
            <div className={styles.paragraph}>
              <p className={styles.createYourAccountToE}>
                Create your account to explore English
              </p>
            </div>
          </div>
        </div>
        <div className={styles.form}>
          <div className={styles.container5}>
            <div className={styles.label}>
              <p className={styles.fullName}>Full Name</p>
            </div>
            <div className={styles.input}>
              <p className={styles.johnDoe}>John Doe</p>
              <img src="../image/mia0crbu-6f8job1.svg" className={styles.icon2} />
            </div>
          </div>
          <div className={styles.container6}>
            <div className={styles.label2}>
              <p className={styles.fullName}>Email</p>
            </div>
            <div className={styles.input}>
              <p className={styles.johnDoe}>your.email@example.com</p>
              <img src="../image/mia0crbu-dp05dns.svg" className={styles.icon2} />
            </div>
          </div>
          <div className={styles.container7}>
            <div className={styles.label3}>
              <p className={styles.fullName}>Password</p>
            </div>
            <div className={styles.input2}>
              <p className={styles.johnDoe}>Create a strong password</p>
              <img src="../image/mia0crbu-5itagza.svg" className={styles.icon2} />
              <img src="../image/mia0crbu-pcfle2s.svg" className={styles.icon3} />
            </div>
            <div className={styles.paragraph2}>
              <p className={styles.mustBeAtLeast8Charac}>
                Must be at least 8 characters
              </p>
            </div>
          </div>
          <div className={styles.container8}>
            <div className={styles.label4}>
              <p className={styles.fullName}>Confirm Password</p>
            </div>
            <div className={styles.input3}>
              <p className={styles.johnDoe}>Re-enter your password</p>
              <img src="../image/mia0crbu-5itagza.svg" className={styles.icon2} />
              <img src="../image/mia0crbu-pcfle2s.svg" className={styles.icon3} />
            </div>
          </div>
          <div className={styles.container9}>
            <div className={styles.primitiveButton} />
            <div className={styles.label5}>
              <div className={styles.autoWrapper}>
                <p className={styles.iAgreeToThe}>I agree to the</p>
                <div className={styles.button}>
                  <p className={styles.termsOfService}>Terms of Service</p>
                </div>
                <div className={styles.button2}>
                  <p className={styles.termsOfService}>Privacy Policy</p>
                </div>
              </div>
              <p className={styles.and}>and</p>
            </div>
          </div>
          <div className={styles.button3}>
            <p className={styles.createAccount}>Create Account</p>
          </div>
          <div className={styles.container11}>
            <div className={styles.container10} />
            <div className={styles.text3}>
              <p className={styles.orSignUpWith}>or sign up with</p>
            </div>
            <div className={styles.container10} />
          </div>
          <div className={styles.container12}>
            <div className={styles.button4}>
              <img src="../image/mia0crbu-2rb7iqy.svg" className={styles.icon4} />
              <div className={styles.text4}>
                <p className={styles.google}>Google</p>
              </div>
            </div>
            <div className={styles.button5}>
              <img src="../image/mia0crbu-ks98wc0.svg" className={styles.icon4} />
              <div className={styles.text5}>
                <p className={styles.google}>Facebook</p>
              </div>
            </div>
          </div>
          <div className={styles.paragraph3}>
            <p className={styles.alreadyHaveAnAccount}>Already have an account?</p>
            <div className={styles.button6}>
              <p className={styles.termsOfService}>Log In</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

export default Component;
