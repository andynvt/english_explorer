import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.sentenceLearningPage}>
      <div className={styles.container4}>
        <div className={styles.container3}>
          <div className={styles.button}>
            <img src="../image/mia0od0u-63osvsy.svg" className={styles.icon} />
            <div className={styles.text}>
              <p className={styles.back}>Back</p>
            </div>
          </div>
          <div className={styles.appLogo}>
            <div className={styles.container}>
              <img src="../image/mia0od0u-f7cov2z.svg" className={styles.icon} />
            </div>
            <div className={styles.container2}>
              <div className={styles.text2}>
                <p className={styles.english}>English</p>
              </div>
              <div className={styles.text3}>
                <p className={styles.explorer}>Explorer</p>
              </div>
            </div>
          </div>
        </div>
        <div className={styles.heading1}>
          <p className={styles.cafePhrases}>Cafe Phrases</p>
        </div>
      </div>
      <div className={styles.container20}>
        <div className={styles.container19}>
          <div className={styles.container6}>
            <div className={styles.container5}>
              <div className={styles.heading2}>
                <p className={styles.whatWouldYouRecommen}>
                  What would you recommend?
                </p>
              </div>
              <div className={styles.button2}>
                <img src="../image/mia0od0u-i5xilim.svg" className={styles.icon2} />
              </div>
            </div>
            <div className={styles.button3}>
              <p className={styles.showTranslation}>Show translation</p>
            </div>
          </div>
          <div className={styles.container10}>
            <div className={styles.heading3}>
              <p className={styles.wordBreakdown}>Word Breakdown</p>
            </div>
            <div className={styles.container9}>
              <div className={styles.container7}>
                <div className={styles.badge}>
                  <p className={styles.whatWouldYou}>What would you</p>
                </div>
                <div className={styles.paragraph}>
                  <p className={styles.wordBreakdown}>
                    Polite way to ask for suggestion
                  </p>
                </div>
              </div>
              <div className={styles.container8}>
                <div className={styles.badge2}>
                  <p className={styles.whatWouldYou}>recommend</p>
                </div>
                <div className={styles.paragraph2}>
                  <p className={styles.wordBreakdown}>
                    To suggest something as good
                  </p>
                </div>
              </div>
            </div>
          </div>
          <div className={styles.container18}>
            <div className={styles.heading32}>
              <p className={styles.wordBreakdown}>Practice</p>
            </div>
            <div className={styles.container17}>
              <div className={styles.container13}>
                <div className={styles.container11}>
                  <img
                    src="../image/mia0od0u-y8znslv.svg"
                    className={styles.icon}
                  />
                </div>
                <div className={styles.container12}>
                  <div className={styles.paragraph3}>
                    <p className={styles.english}>Shadowing Mode</p>
                  </div>
                  <div className={styles.paragraph4}>
                    <p className={styles.listenAndRepeat}>Listen and repeat</p>
                  </div>
                </div>
              </div>
              <div className={styles.container16}>
                <div className={styles.container14}>
                  <img
                    src="../image/mia0od0u-iihv6l0.svg"
                    className={styles.icon}
                  />
                </div>
                <div className={styles.container15}>
                  <div className={styles.paragraph5}>
                    <p className={styles.english}>Repeat After Me</p>
                  </div>
                  <div className={styles.paragraph6}>
                    <p className={styles.listenAndRepeat}>Practice pronunciation</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div className={styles.button4}>
          <img src="../image/mia0od0u-m8izmdr.svg" className={styles.icon3} />
          <p className={styles.saveToJournal}>Save to Journal</p>
        </div>
      </div>
      <div className={styles.container22}>
        <div className={styles.button5}>
          <img src="../image/mia0od0u-stuwqxu.svg" className={styles.icon} />
          <div className={styles.text4}>
            <p className={styles.previous}>Previous</p>
          </div>
        </div>
        <div className={styles.container21}>
          <div className={styles.paragraph7}>
            <p className={styles.progress}>Progress</p>
          </div>
          <div className={styles.paragraph8}>
            <p className={styles.a23}>2/3</p>
          </div>
        </div>
        <div className={styles.button6}>
          <div className={styles.text4}>
            <p className={styles.previous}>Next</p>
          </div>
          <img src="../image/mia0od0u-saz3ee4.svg" className={styles.icon} />
        </div>
      </div>
    </div>
  );
}

export default Component;
