@ConsultDoctor_BookAppointment @OnePulseRegression @pulseRegression @Sanity
Feature: Verify Consult Doctor Book Appointment functionality on one pulse App


  Scenario Outline: Verify the Home screen validation using "Continue with Email"
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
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
    And I enter my height and weight details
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
    #And I click the continue button
    Then I click skip buttons
    Then user should be landed home screen
  #  And I click the pulsemate pop up in Customerconnect screen

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |


  Scenario: Verify User should be able to navigate to BMI page
    Then I click the Health icon in Home screen
    Then I click the Booking chat icon in My Consult Doctor
#    And I verify following texts are displayed
#      | Please Provide Details For BMI For Your Consultation. |
#      | What is your Height?                                  |
#      | Take a Selfie                                         |
#      | Calculate BMI                                         |
#
#  Scenario: Verify User should be able to navigate to Calculate BMI page
#    And Enter the Feet count in calculate BMI Screen
#      | Comments | 05 |
#    And Enter the Inch count in calculate BMI Screen
#      | Comments | 07 |
#    And Enter the weight count in calculate BMI Screen
#      | Comments | 75 |
#    And I click the Take a Selfie icon in Calculate BMI icon
#    And I give camera permission
#    Then I take picture from Camera
#    Then I click the GOT it button in pop up screen
#
#  Scenario: Verify User should be able to navigate to Height page
#    And I click the Calculate BMI button in weight screen
#    And I verify following texts are displayed
#      | Please Provide Details For BMI For Your Consultation. |
#      | What is your Height?                                  |
#    And I click the continue button
#    And I click the continue button

  Scenario: Verify User should be able to navigate to  allergies page
    And I verify following texts are displayed
      | Do you have any allergies?                                                                                  |
      | We need to know your allergy so that your doctor can be informed and provide you the treatment accordingly. |
      | Common Allergies                                                                                            |
      | Dust Mites                                                                                                  |
      | show more                                                                                                   |
    And I click the Dust Mites icon
    And I click the continue button

  Scenario: Verify User should be able to navigate to Confirm Details page
    And I verify following texts are displayed
      | Confirm Details                                                         |
      | Thank you for sharing your details. Please confirm your details.        |
      | Gender                                                                  |
      | Date of Birth                                                           |
      | Height                                                                  |
      | Weight                                                                  |
      | BMI                                                                     |
      | Allergies                                                               |
      | By clicking on Continue, you are agreeing to Pulse Terms and Conditions |
    And I click the continue button
    And I click the Close icon in pdf section
   # And I click the continue button
    And I click the continue button in confirm details screen

  Scenario: Verify User should be able to navigate to General Physician page
    Then I wait for 3 sec
    And I verify following texts are displayed
      | Mental Health     |
      | General Physician |
      | Ear Nose Throat   |
      | Gynaecologist     |
      | Psychologist      |
    And I click the General Physician icon in select speciality screen

  Scenario: Verify User should be able to navigate to General Physician page
    Then I wait for 3 sec
    And I verify following texts are displayed
      | General Physician |
      | Profile           |
      | Chat              |
      | Book Appointment  |
#    And I click the General Physician icon in select speciality screen
#    And I click the Mental Health icon in select doctor screen
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Looking for                                   |
#      | Sorry! No doctor is found with this Category. |

  Scenario: Verify User should be able to navigate to What are the symptoms? page
 #   And I click the Mental Health icon in select doctor screen
#    And I click the General Physician icon in select speciality screen
    And I click the chat icon in select a Doctor screen
    And I verify following texts are displayed
      | What are the symptoms? |
      | No Symptom             |
      | Headache               |
      | Fever                  |
    And I click the No Symptom icon in symptoms screen
    And I click the continue button
    And Enter the Medication name in Medications Screen
      | Comments | yoga |
    And I click the Plus icon in Medications screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Share with this session only page
    Then I wait for 3 sec
    And I verify following texts are displayed
      | Share with this session only |
    And I click share with this session only icon
    And I click the continue button

  Scenario: Verify User should be able to navigate to Confirm Details page
    Then I wait for 5 sec
    And I verify following texts are displayed
      | Confirm Details                                                  |
      | Thank you for sharing your details. Please confirm your details. |
    And I click the continue button in confirm details screen
    And I click the Grant Access in Need to access the camera icon
    And I give camera permission
    Then I wait for 5 sec
    And Enter the chat with Doctor screen
      | Comments | yoga |
    And I click the Send icon in Chat with Doctor screen