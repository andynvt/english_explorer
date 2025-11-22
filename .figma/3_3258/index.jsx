import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.app}>
      <div className={styles.vocabularyLearningPa}>
        <div className={styles.container4}>
          <div className={styles.container3}>
            <div className={styles.button}>
              <img src="../image/mia0rr8g-o5i4cp3.svg" className={styles.icon} />
              <div className={styles.text}>
                <p className={styles.back}>Back</p>
              </div>
            </div>
            <div className={styles.appLogo}>
              <div className={styles.container}>
                <img src="../image/mia0rr8g-jcagm9i.svg" className={styles.icon} />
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
            <p className={styles.cafeVocabulary}>Cafe Vocabulary</p>
          </div>
        </div>
        <div className={styles.container15}>
          <div className={styles.container12}>
            <img
              src="../image/mia0rr8i-c1zca23.png"
              className={styles.imageWithFallback}
            />
            <div className={styles.container11}>
              <div className={styles.container6}>
                <div className={styles.container5}>
                  <div className={styles.heading2}>
                    <p className={styles.coffee}>Coffee</p>
                  </div>
                  <div className={styles.button2}>
                    <img
                      src="../image/mia0rr8g-am23owp.svg"
                      className={styles.icon2}
                    />
                  </div>
                </div>
                <p className={styles.aKFi}>/ˈkɒfi/</p>
              </div>
              <div className={styles.container7}>
                <div className={styles.heading3}>
                  <p className={styles.meaning}>Meaning</p>
                </div>
                <div className={styles.paragraph}>
                  <p className={styles.aHotDrinkMadeFromRoa}>
                    A hot drink made from roasted coffee beans
                  </p>
                </div>
              </div>
              <div className={styles.container10}>
                <div className={styles.container8} />
                <div className={styles.container9}>
                  <div className={styles.paragraph2}>
                    <p className={styles.thisCoffeeTastesAmaz}>
                      This coffee tastes amazing!
                    </p>
                  </div>
                  <img
                    src="../image/mia0rr8g-1f04hbe.svg"
                    className={styles.icon}
                  />
                </div>
              </div>
            </div>
          </div>
          <div className={styles.button3}>
            <img src="../image/mia0rr8g-pmxzbyk.svg" className={styles.icon3} />
            <p className={styles.saveToJournal}>Save to Journal</p>
          </div>
          <div className={styles.container14}>
            <div className={styles.button4}>
              <img src="../image/mia0rr8g-e27gcpc.svg" className={styles.icon} />
              <div className={styles.text4}>
                <p className={styles.previous}>Previous</p>
              </div>
            </div>
            <div className={styles.container13}>
              <div className={styles.paragraph3}>
                <p className={styles.progress}>Progress</p>
              </div>
              <div className={styles.paragraph4}>
                <p className={styles.a13}>1/3</p>
              </div>
            </div>
            <div className={styles.button5}>
              <div className={styles.text5}>
                <p className={styles.thisCoffeeTastesAmaz}>Next</p>
              </div>
              <img src="../image/mia0rr8g-20bts4u.svg" className={styles.icon} />
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

export default Component;
