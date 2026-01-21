@ConsultDoctor_Editstart @OnePulseRegression @pulseRegression @Sanity
Feature: Verify Consult Doctor Edit Start chat functionality on one pulse App

  Scenario: Verify User should be able to navigate to Home Screen
    Given User has pulse app
    And I assign "${onepulse.login.Book.Appointment}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | Test@123       |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen
   # And I click the pulsemate pop up in Customerconnect screen

  Scenario: Verify User should be able to navigate to Health page
    Then I click the Health icon in Home screen
    Then I click the start chat icon in My Consult Doctor
    And I verify following texts are displayed
      | Confirm Details |
      | Gender          |

  Scenario: Verify User should be able to navigate to Edit confirm page
    And I clicks on "Gender" in confirm screen
    And I clicks on "Female" in app screen
    And I clicks on "Save" in app screen
    And I verify following texts are displayed
      | Female |
    And I clicks on "Height" in confirm screen
    And Enter the Feet count in calculate BMI Screen
      | Comments | 05 |
    And I clicks on "What is your Height?" in confirm screen
   # And I click the Calculate BMI button in weight screen
   # And I click the continue button
    And I clicks on "Save" in app screen
    And I verify following texts are displayed
      | 5ft 1in |

  Scenario: Verify User should be able to navigate to Edit weight confirm page
    And I clicks on "Weight" in confirm screen
    And Enter the weight count in calculate BMI Screen
      | Comments | 75 |
    And I clicks on "What is your Height?" in confirm screen
    And I clicks on "Save" in app screen
  #  And I click the Calculate BMI button in weight screen
  #  And I clicks on "Save" in app screen
    And I click the continue button in confirm details screen
    And I click the General Physician icon in select speciality screen
#    And I verify following texts are displayed
#      |75lbs  |

  Scenario: Verify User should be able to navigate to Select Doctor screen
   # And I click the Mental Health icon in select doctor screen
   # And I click the General Physician icon in select speciality screen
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
      | Comments | Edityoga |
    And I click the Send icon in Chat with Doctor screen
    And I click the Back button in chat with Doctor screen


