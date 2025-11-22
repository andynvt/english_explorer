import React from 'react';

import styles from './index.module.scss';

const Component = () => {
  return (
    <div className={styles.profileScreen}>
      <div className={styles.container4}>
        <div className={styles.appLogo}>
          <div className={styles.container}>
            <img src="../image/mi9zl6hp-1rg3zvd.svg" className={styles.icon} />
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
          <div className={styles.primitiveSpan}>
            <img
              src="../image/mi9zl6hs-9dpghmq.png"
              className={styles.primitiveImg}
            />
          </div>
          <div className={styles.heading2}>
            <p className={styles.johnDoe}>John Doe</p>
          </div>
          <div className={styles.paragraph}>
            <p className={styles.johndoeEmailCom}>johndoe@email.com</p>
          </div>
        </div>
      </div>
      <div className={styles.container8}>
        <div className={styles.container5}>
          <p className={styles.a156}>156</p>
          <div className={styles.paragraph2}>
            <p className={styles.wordsLearned}>Words Learned</p>
          </div>
        </div>
        <div className={styles.container6}>
          <p className={styles.a89}>89</p>
          <div className={styles.paragraph3}>
            <p className={styles.sentencesLearned}>Sentences Learned</p>
          </div>
        </div>
        <div className={styles.container7}>
          <p className={styles.a89}>12</p>
          <div className={styles.paragraph4}>
            <p className={styles.placesExplored}>Places Explored</p>
          </div>
        </div>
      </div>
      <div className={styles.container18}>
        <p className={styles.settings}>Settings</p>
        <div className={styles.container17}>
          <div className={styles.button}>
            <div className={styles.container10}>
              <div className={styles.container9}>
                <img src="../image/mi9zl6hp-ou6hggg.svg" className={styles.icon2} />
              </div>
              <div className={styles.text3}>
                <p className={styles.notifications}>Notifications</p>
              </div>
            </div>
            <div className={styles.container11}>
              <div className={styles.text4}>
                <p className={styles.on}>On</p>
              </div>
              <img src="../image/mi9zl6hp-rbk44vy.svg" className={styles.icon3} />
            </div>
          </div>
          <div className={styles.button2}>
            <div className={styles.container12}>
              <div className={styles.container9}>
                <img src="../image/mi9zl6hp-vn1avcm.svg" className={styles.icon2} />
              </div>
              <div className={styles.text3}>
                <p className={styles.notifications}>Language</p>
              </div>
            </div>
            <div className={styles.container13}>
              <div className={styles.text5}>
                <p className={styles.on}>Vietnamese</p>
              </div>
              <img src="../image/mi9zl6hp-rbk44vy.svg" className={styles.icon2} />
            </div>
          </div>
          <div className={styles.button3}>
            <div className={styles.container14}>
              <div className={styles.container9}>
                <img src="../image/mi9zl6hp-1zvxo7z.svg" className={styles.icon2} />
              </div>
              <div className={styles.text6}>
                <p className={styles.privacy}>Privacy</p>
              </div>
            </div>
            <img src="../image/mi9zl6hp-rbk44vy.svg" className={styles.icon2} />
          </div>
          <div className={styles.button4}>
            <div className={styles.container15}>
              <div className={styles.container9}>
                <img src="../image/mi9zl6hp-gvwnqbm.svg" className={styles.icon2} />
              </div>
              <div className={styles.text3}>
                <p className={styles.notifications}>About</p>
              </div>
            </div>
            <div className={styles.container16}>
              <div className={styles.text5}>
                <p className={styles.on}>v1.0.0</p>
              </div>
              <img src="../image/mi9zl6hp-rbk44vy.svg" className={styles.icon2} />
            </div>
          </div>
        </div>
        <div className={styles.button5}>
          <img src="../image/mi9zl6hp-7wjxmlr.svg" className={styles.icon2} />
          <div className={styles.text7}>
            <p className={styles.signOut}>Sign Out</p>
          </div>
        </div>
      </div>
      <div className={styles.container19}>
        <div className={styles.paragraph5}>
          <p className={styles.englishExplorer2024}>English Explorer © 2024</p>
        </div>
        <div className={styles.paragraph6}>
          <p className={styles.englishExplorer2024}>
            Made with ❤️ for language learners
          </p>
        </div>
      </div>
      <div className={styles.container20}>
        <div className={styles.button6}>
          <img src="../image/mi9zl6hp-k17193x.svg" className={styles.icon4} />
          <div className={styles.text8}>
            <p className={styles.englishExplorer2024}>Home</p>
          </div>
        </div>
        <div className={styles.button7}>
          <img src="../image/mi9zl6hp-rqp5n12.svg" className={styles.icon4} />
          <div className={styles.text9}>
            <p className={styles.englishExplorer2024}>Camera</p>
          </div>
        </div>
        <div className={styles.button8}>
          <img src="../image/mi9zl6hp-dp7bl8l.svg" className={styles.icon4} />
          <div className={styles.text10}>
            <p className={styles.englishExplorer2024}>Lessons</p>
          </div>
        </div>
        <div className={styles.button9}>
          <img src="../image/mi9zl6hp-hozo8du.svg" className={styles.icon4} />
          <div className={styles.text11}>
            <p className={styles.englishExplorer2024}>Journal</p>
          </div>
        </div>
        <div className={styles.button10}>
          <img src="../image/mi9zl6hp-h4j45va.svg" className={styles.icon4} />
          <div className={styles.text12}>
            <p className={styles.profile}>Profile</p>
          </div>
        </div>
      </div>
    </div>
  );
}

export default Component;
