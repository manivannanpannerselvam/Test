@OnePulseRegression @iOSdropDownTest @myRewards
  
Feature: Verify that user can access My Rewards feature
#Login with a user who does not have any rewards
  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 10 sec
    Then I change the language as required on registration page
    And I click the Sign in link
    Then I verify below language options on toggle bar as per specified lbu on login page

  Scenario: login to the app with correct credentials using "Continue with Email"
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

    
  Scenario: User should be able to access My Rewards screen
    And I clicks on My Rewards button (android.widget.ImageView on the Home Page)
#   Add the permission grant implementation similar to "I clicks on My Environment icon" step
    Then User verify following texts are displayed in My Rewards screen
      |${myRewards.title}|
      |${myRewards.badges}|
      |${myRewards.vouchers}|
#  - should return 2 elements
      |${myRewards.number}|
      |${myRewards.discover}|

  Scenario: User should be able to View the available Rewards
      And User clicks on "ViewAll" button to View the available Rewards
      |${myRewards.viewAllLink}|
    Then User verify following texts are displayed in My Rewards screen
      |${myRewards.discover}|
      |${myRewards.badges}|
      |${myRewards.vouchers}|
#      Validate the static rewards- Symptom Checker, Friend referral, Health Check


    And user clicks on "Check Now" Button
      |${myRewards.viewall.checkNowButton}|
#   Close button varies based on the Reward type - Symptom Checker, Friend referral, Health Check
    And I close the pop-up window
    And I click on "Back" button


  Scenario: User should be able to View the available Rewards via Discover Rewards
    When I scroll down till "${myRewards.title}" element displayed
    Then User verify following texts are displayed in My Rewards screen
      |${myRewards.NoRewards.title}|
      |${myRewards.NoRewards.description}|
    When user clicks on '${myRewards.NoRewards.discoverButton}' button
    Then User verify following texts are displayed in My Rewards screen
#    Add the displaying rewards if they are static
    And I click on "Back" button


  Scenario: User access My Rewards FAQ
    When I scroll down till "${myRewards.title}" element displayed


  Scenario Outline: Verify the Q&A are expandable
    And I click on "<Question>" button
    Then User verify following texts are displayed in My Rewards screen
      |<Answer>|
    And I scroll down
  Examples:
      |Question| Answer|
      | ${myRewards.faq.1}                               | ${myRewards.faq.1.ans}|
      | ${myRewards.faq.2}                               | ${myRewards.faq.2.ans}|
      | ${myRewards.faq.3}                               | ${myRewards.faq.3.ans}|
      | ${myRewards.faq.4}                               | ${myRewards.faq.4.ans}|
      | ${myRewards.faq.5}                               | ${myRewards.faq.5.ans}|
      | ${myRewards.faq.6}                               | ${myRewards.faq.6.ans}|
      | ${myRewards.faq.7}                               | ${myRewards.faq.7.ans}|
      | ${myRewards.faq.8}                               | ${myRewards.faq.8.ans}|
      | ${myRewards.faq.9}                               | ${myRewards.faq.9.ans}|


  Scenario: Verify the User navigated back to Home Screen
    When I scroll down till "${myRewards.title}" element displayed
    And I click on "Back" button
    Then user should be landed to "Home" screen


  Scenario: Verify the user can access My Rewards via Profile
#    add a different user login here to verify if it is possible to automate the number of Vouchers & BEnefits
    Then user navigate to account page
    And user click "${myRewards.profile.option}" option on Profile Settings screen
    Then I wait for 5 sec
    Then User verify following texts are displayed in My Rewards screen
      |${myRewards.title}|
#    Extend the scenarios if there is any specific Reward to be validated