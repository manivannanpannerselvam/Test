@Dietician_Negative  @OnePulseRegression @pulseRegression @OPUATRegressionSG
Feature: Verify Dietician Negative Flow functionality on one pulse App

  Scenario Outline: Verify the Home screen validation using "Continue with Email"
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 5 sec
  #  Then I change the language as required on registration page
    When user enters registration details
      | FirstName | Diet           |
      | LastName  | Test           |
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
    And I click the Done icon
    And I click the continue button
    And I select the  Male icon
    And I click the continue button
    Then I wait for 5 sec
#  #  And I enter my height and weight details
    And I click the continue button
    And I click on Calculate BMI button
    And I click the continue button
    And I select the "How active are you?" in doing exercise
    And I click the continue button
    And I select my favorite food dietary
    And I click the continue button
    And I answer as "Yes" to "Any Food allergies?"
    And I click the continue button
    Then I wait for 3 sec
    And I verify that "Tracking your activity is trending" is displayed
    And I click the continue button
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    And I enter NRIC number last 4 digits "122F"
   # And I click the continue button
    Then I click skip buttons
    Then user should be landed to "Home" screen

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |

#    Scenario: User should be able to login on app with correct credentials using "Continue with Gmail"
#    Given User has pulse app

  Scenario: Verify User should be able to navigate to Dietician page
    Then I click the Health icon in Home screen
    Then I click the Dietician in Health Screen
    And I clicks on "Doctor" in app screen
    And I click the continue button
    Then I wait for 3 sec
    And Enter the Service Number in Service Number Screen
      | ServiceNumber | 05 |
    And Enter the Issue Organization in Service Number Screen
      | ServiceNumber | 07 |
    And Enter the Valid Till im Service Number Screen
      | ServiceNumber | 124-12-2025 |
    And I clicks on "What is your service number?" in app screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to specialisation page
    And I clicks on "General Physician" in app screen
    And I click the continue button
    And I click the continue button
    And I verify following texts are displayed
      | Educational Details |
    And Enter the Degree Name in Eductaion Details Screen
      | ServiceNumber | MBBS |
    And Enter the study Name in Eductaion Details Screen
      | ServiceNumber | Denist |
    And I clicks on "Educational Details" in app screen
#    And Enter the year Name in Eductaion Details Screen
#      | ServiceNumber | 2020 |
    And Enter the year Name in Eductaion Details Screen
      | ServiceNumber | 202020 |
    And I clicks on "Educational Details" in app screen
    And Enter the university Name in Eductaion Details Screen
      | ServiceNumber | 202020 |
    And I clicks on "Educational Details" in app screen
    And I click the continue button
#
#
#    # Valid Failure -Issue id - PCAONEPULSE-21033

  Scenario: Verify User should be able to navigate to Educational Details page
    And I Enter the "Enter Hospital/Clinic Name" in "Test University" in home screen
    And I Enter the "Enter Location" in "Singapore" in home screen
    And I Enter the "Start Date" in "10" in dynamic start date Experience screen
    And I Enter the "End Date" in "10" in dynamic End date Experience screen
    And I Enter the "Start Date" in "2030" in dynamic start years Experience screen
    And I Enter the "End Date" in "2010" in dynamic End years Experience screen
    And I clicks on "Add Experience" in app screen
    And I Enter the "Enter profile title if any" in "MBBSDOCTOR" in Doctor profile screen
    And I click the continue button
    Then verify Add Experience message "Add Experience"
