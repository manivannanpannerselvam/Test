@MedicineReminders @OnePulseRegression @pulseRegression @OPUATRegressionSG  @ignore

Feature: Verify Medicine Reminder Positive Flow functionality on one pulse App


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
  #  And I enter my height and weight details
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
   # And I click the pulsemate pop up in Customerconnect screen

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |
#
  Scenario: Verify User should be able to navigate to Dietician page
  #  And User has pulse app
 #   And I click the pulsemate pop up in Customerconnect screen
    Then I click the Health icon in Home screen
    And I clicks on click here icon in medical Reminder
    Then I wait for 3 sec
    And I clicks on "Add New Reminder" in app screens
    And I Enter the "Enter Medicine Name" in "GAS" in home screen
    And I click the Medicine Info field
    And I clicks on Schdule Field in Add medicine screen
    And I clicks on "Select Strength/Unit" in app screens
    And I clicks on "Tablet (unit)" in app screens
  #  And I clicks on "Next" in app screens
    And I clicks on Next icon in app screens
    And I verify following text displayed in Add medicine screen
      | Frequency     |
      | Dosage Timing |
      | Start Date    |
    And I clicks on Timing in Add medcine screen
    And I clicks on "Before meal" in app screens
   # And I clicks on "Next" in app screens
    And I clicks on Next icon in app screens
###
  Scenario: Verify User should be able to navigate to More Setting page
    And I verify following text displayed in Add medicine screen
      | More Setting |
    And I Enter the "Condition" in "NORMAL" in home screen
    And I Enter the "How many pills do you have in your stock?" in "10" in dynamic Experience screen
    Then I wait for 3 sec
    And I clicks the Done button in Add medicine screen
   # And I clicks on "Done" in app screens
    And I verify following texts are displayed
      | GAS added successfully! |
    And I clicks on "Add another Med" in app screens
    And I Enter the "Enter Medicine Name" in "GAS" in home screen
    And I click the Medicine Info field
    And I clicks on Schdule Field in Add medicine screen
    And I clicks on "Select Strength/Unit" in app screens
    And I clicks on "Tablet (unit)" in app screens
    And I clicks on Next icon in app screens
    And I verify following text displayed in Add medicine screen
      | Frequency     |
      | Dosage Timing |
      | Start Date    |
    And I clicks on Timing in Add medcine screen
    And I clicks on "Before meal" in app screens
    And I clicks on Next icon in app screens
    And I verify following text displayed in Add medicine screen
      | More Setting |
    And I Enter the "Condition" in "NORMAL" in home screen
    And I Enter the "How many pills do you have in your stock?" in "10" in dynamic Experience screen
    Then I wait for 3 sec
    And I clicks the Done button in Add medicine screen
    And I verify following texts are displayed
      | GAS added successfully! |
    And I clicks on "Add another Med" in app screens

  Scenario: Verify User should be able to navigate to Enter Medicine Name page
    And I Enter the "Enter Medicine Name" in "GAS" in home screen
    And I click the Medicine Info field
    And I clicks on Schdule Field in Add medicine screen
    And I clicks on "Select Strength/Unit" in app screens
    And I clicks on "Tablet (unit)" in app screens
    And I clicks on Next icon in app screens
    And I verify following text displayed in Add medicine screen
      | Frequency     |
      | Dosage Timing |
      | Start Date    |
    And I clicks on Timing in Add medcine screen
    And I clicks the start Date in Calendar field
    And I clicks on "Okay" in app screens
    And I clicks on "Before meal" in app screens
    And I clicks on Next icon in app screens
    And I Enter the "Condition" in "NORMAL" in home screen
    And I Enter the "How many pills do you have in your stock?" in "10" in dynamic Experience screen
    Then I wait for 3 sec
    And I clicks the Done button in Add medicine screen
    And I verify following texts are displayed
      | GAS added successfully! |
    And I clicks on Not now icon in app screen
#    And I verify following texts are displayed
#      | GAS |
#    And I click the Future Date in calendar field
#    And I verify following texts are displayed
#      | GAS |
    And I click the Back button in medical remainder
##
  Scenario: Verify User should be able to navigate to calendar page
    When I scroll down
    And  I click the calendar in Health tab
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Medicine Reminder |
#    And I clicks on "All Events" in app screens
#    And I verify following texts are displayed
#      | Medicine Reminders |
#      | Appointments       |
#      | Vaccination        |







