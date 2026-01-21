@MyContentFirst @OnePulseRegression @pulseRegression @sanity @OPUATRegressionSG
Feature: Verify MyContent functionality on one pulse App

  Scenario Outline: Verify the Home screen validation using "Continue with Email"
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 5 sec
 #   Then I change the language as required on registration page
    When user enters registration details
      | FirstName | Diet |
      | LastName  | Test  |
      | Email     | ${PULSE_EMAIL} |
      | Password  | Pas$1234       |
    And taps on continue "Sign_Up" button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 5 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | 98678419 |
    And I click the continue button
    And I choose my wellness goals under wellness plan screen
    And I click the continue button
    And I click the date in Date of Birth field
#    And I Select the "mobile number" in welcome to pulse
#      | mobileNumber | 13 |
    And I click the Done icon
    And I click the continue button
    And I select the  Male icon
    And I click the continue button
  #  And I enter my height and weight details
    And I click on Calculate BMI button
    And I click the continue button
    And I select the "How active are you?" in doing exercise
    And I click the continue button
    And I select my favorite food dietary
    And I click the continue button
    And I answer as "Yes" to "Food Allergies are common?"
    And I click the continue button
    And I verify that "Tracking your activity is trending" is displayed
    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    And I enter NRIC number last 4 digits "122F"
   # And I click the continue button
    Then I click skip buttons
    Then user should be landed home screen
  #  And I click the pulsemate pop up in Customerconnect screen

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |

  Scenario: Verify User should be able to navigate to Health channel page
  #  And User has pulse app
  #  And I clicks on "Content" in app screen
    And I clicks on "Content" in Home screen
    Then I wait for 15 sec
 #   And I click the First Image in Health channel
    Then I wait for 15 sec
    And I verify following text are displayed in health channel
      | Like    |
      | Share   |
      | Comment |

  Scenario: Verify User should be able to Like the post
    And I read the Post count data in Covid-19 screen
    And I Like the post
    And  I read the Post cound after click the Like button
    And I Like the post

  Scenario: Verify User should be able to Share the post
    And I share the post
    Then I Verify the share with friends popup

  Scenario: Verify User should be able to Comment the post
    And I read the Comment count in Covid-19 screen
    And I click the comment icon in Covid-19 screen
    And I commented in the posts "${Health.topic.comment}"
    And  I read the Post count after click the comments button


  Scenario: Verify User should be able to see the Like, Share, Comment options on full page article post
    Then I click on Covid-19  topic for details full view
    Then I wait for 15 sec
    And I verify following text are displayed in health channel
      | Like    |
      | Share   |
      | Comment |

  Scenario: Verify User should be able to Like the post- Full page article post
    And I Like the post
    And I share the post
    Then I navigate back to previous page



