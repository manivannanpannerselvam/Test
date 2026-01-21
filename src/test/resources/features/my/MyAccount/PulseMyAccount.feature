@MyAccount_my @OnepulseRegression @OPUATRegressionMY
Feature: Verify My accounts options in Account screen
  1)My wearable
  2)My Rewards
  3)My Notifications
  4)My Feedback
  5)Pulse Personalised


  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${onepulse.login.edit.profile}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 5 sec
    And I click the Sign in link

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | ${pulse.edit}  |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Navigate to account screen and verify all the options
    Given user navigate to account page
    Then I wait for 2 sec
    And user should verify following options on account screen
      | ${my.wearable.text}       |
      | ${my.rewards.text}        |
      | ${my.notification.text}   |
      | ${icon.mySettings}        |
      | ${my.feedback.text}       |
      | ${icon.legal&Privacy}     |
      | ${pulsePersonalised.text} |
      | ${sign.out.button.text}   |
      | ${logs.text}              |

  Scenario: Verify wearable screen in Account tab
    And I click on "${my.wearable.text}" link in Account screen
    Then I wait for 2 sec
    Then I verify following text are displayed under My Wearables screen
      | ${wearables.title}       |
      | ${wearables.subTitle}    |
      | ${wearables.description} |
      | ${wearables.fitbit}      |
      | ${wearables.garmin}      |
    And I verify following wearables are displayed as per the device
      | ${apple.health.text}##${wearables.googleFit} |

  Scenario: navigate back to account screen from my wearable screen
    And user navigate back to the Home screen from My Wearables screen
    And I wait for 2 sec

  Scenario: Navigate to account screen
    Given user navigate to account page
    Then I wait for 2 sec

  Scenario: Verify reward screen in Account tab
    And I click on "${my.rewards.text}" link in Account screen
    Then I wait for 2 sec
    Then User verify following texts are displayed in My Rewards screen
      | ${myRewards.title}    |
      | ${myRewards.badges}   |
      | ${myRewards.vouchers} |
      | ${myRewards.discover} |
      | ${my.rewards.text}    |

  Scenario: User access My Rewards FAQ
    When I scroll down
    Then I wait for 2 sec
    Then User verify following texts are displayed in My Rewards screen
      | ${myRewards.faq.title} |

  Scenario Outline: Verify the FAQ on my rewards screen
    Then User verify following faqs and answers "<Question_locator>" are displayed in My Rewards screen
      | <ExpectedQuestion> |
    And I expand faq "<Question_locator>" in My Rewards screen
    Then User verify following faqs and answers "<Answer_locator>" are displayed in My Rewards screen
      | <ExpectedAnswer> |
    And I expand faq "<Question_locator>" in My Rewards screen
    Examples:
      | ExpectedQuestion                           | ExpectedAnswer                                                                                                                                                                       | Question_locator           | Answer_locator                 |
      | ${myRewards.faq.1}                         | ${myRewards.faq.1.ans}                                                                                                                                                               | ${myRewards.faq.1}         | ${myRewards.faq.1.ans}         |
      | ${myRewards.faq.2}                         | ${myRewards.faq.2.ans}                                                                                                                                                               | ${myRewards.faq.2}         | ${myRewards.faq.2.ans}         |
      | ${myRewards.faq.3}                         | ${myRewards.faq.3.ans.1}##${myRewards.faq.3.ans.2}##${myRewards.faq.3.ans.3}##${myRewards.faq.3.ans.4}##${myRewards.faq.3.ans.5}##${myRewards.faq.3.ans.6}##${myRewards.faq.3.ans.7} | ${myRewards.faq.3}         | ${myRewards.faq.3.ans.subtext} |
#      | ${myRewards.faq.4.2}##${myRewards.faq.4.3} | ${myRewards.faq.4.ans}                                                                                                                                                               | ${myRewards.faq.4.subtext} | ${myRewards.faq.4.ans}         |
      | ${myRewards.faq.5}                         | ${myRewards.faq.5.ans.1}##${myRewards.faq.5.ans.2}##${myRewards.faq.5.ans.3}##${myRewards.faq.5.ans.4}                                                                               | ${myRewards.faq.5}         | ${myRewards.faq.5.ans.subtext} |
      | ${myRewards.faq.6}                         | ${myRewards.faq.6.ans}                                                                                                                                                               | ${myRewards.faq.6}         | ${myRewards.faq.6.ans}         |
      | ${myRewards.faq.7}                         | ${myRewards.faq.7.ans}                                                                                                                                                               | ${myRewards.faq.7}         | ${myRewards.faq.7.ans}         |
      | ${myRewards.faq.8}                         | ${myRewards.faq.8.ans.1}##${myRewards.faq.8.ans.2}##${myRewards.faq.8.ans.3}                                                                                                         | ${myRewards.faq.8}         | ${myRewards.faq.8.ans.subtext} |
      | ${myRewards.faq.9}                         | ${myRewards.faq.9.ans}                                                                                                                                                               | ${myRewards.faq.9}         | ${myRewards.faq.9.ans}         |

  Scenario: navigate back to account screen from my rewards screen
    Then I click on back button on my reward screen to navigate to account screen
    And I wait for 2 sec

  Scenario: Verify Notification screen in Account tab
    And I click on "${my.notification.text}" link in Account screen
    Then User verify following texts are displayed in My Notification screen
      | ${notification.msg} |

  Scenario: navigate back to account screen from Notification screen
    Then I click on back button on notification screen to navigate to account screen
    And I wait for 2 sec

  Scenario: Verify my feedback screen in Account tab
    And I click on "${my.feedback.text}" link in Account screen
    Then User verify following texts are displayed in My feedback screen
      | ${feedback.static.text} |
      | ${feedback.improvement} |
    Then User verify following feedback options are displayed in My feedback screen
      | ${aime.text}               |
      | ${health.article.text}     |
      | ${bmi.text.uppercase}      |
      | ${wrinkle.text}            |
      | ${health.assessment.text}  |
      | ${babylon.symptom.checker} |
    Then I verify following edit box sample text is displayed in account screen
      | ${share.thought.text} |


  Scenario: Verify the submit functionality in My feedback screen
    Given I select "5" star in feedback screen
    Then I enter feedback
      | Feedback | Test_12345 |
    And I click the Submit icon in Feedback Screen
    And I wait for 2 sec

  Scenario: Verify the Pulse Personalised tab
    And I click on "${pulsePersonalised.text}" link in Account screen
    And I wait for 2 sec
    Then User verify following texts are displayed in pulse personalised screen
      | ${pulsePersonalised.text} |
      | ${data.privacy.text}      |
    Then I verify data and privacy consent in pulse personalised screen
      | ${pulse.personalised.consent.text1} |
      | ${pulse.personalised.consent.text2} |
      | ${pulse.personalised.consent.text3} |
      | ${pulse.personalised.consent.text4} |
      | ${pulse.personalised.consent.text5} |
      | ${pulse.personalised.consent.text6} |
      | ${pulse.personalised.consent.text7} |

  Scenario: Save the consent with data privacy check
    Given I select the data privacy checkbox
    And I click the save button in pulse personalised icons
    Then User verify following texts are displayed in pulse personalised screen
      | ${consent.success.msg.text} |
    And I click the Ok button in pulse personlised screen

  Scenario: Save the consent without data privacy check
    Given I select the data privacy checkbox
    And I click the save button in pulse personalised icons
    Then User verify following texts are displayed in pulse personalised screen
      | ${consent.success.msg.text} |
    And I click the Ok button in pulse personlised screen


  Scenario: navigate back to account screen from pulse personalised screen
    And I click the Back icon in pulse personalised screen
    And I wait for 2 sec


