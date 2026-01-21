@Dietician @OnePulseRegression @pulseRegression @OPUATRegressionSG
Feature: Verify Dietician Positive Flow functionality on one pulse App


  Scenario Outline: Verify the Home screen validation using "Continue with Email"
    Given I generate random number and assign to variable "RANDOM_NUMBER"
    And I assign "pulse${RANDOM_NUMBER}@mailsac.com" to variable "PULSE_EMAIL"
    And User has pulse app
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I wait for 2 sec
    Then I change the country as required on registration page
    Then I wait for 5 sec
#    Then I change the language as required on registration page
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

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |


###
#  Scenario: User should be able to login on app with correct credentials using "Continue with Gmail"
#    Given User has pulse app

  Scenario: Verify User should be able to navigate to Dietician page

    Then I click the Health icon in Home screen
    Then I click the Dietician in Health Screen
    And I clicks on "Doctor" in app screen
    And I click the continue button
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | What is your service number?                                 |
#      | To start getting appointments please complete these details. |
#      | Service Number                                               |
#      | Issuing Organisation                                         |
#      | Valid Till                                                   |
    And Enter the Service Number in Service Number Screen
      | ServiceNumber | 05 |
    And Enter the Issue Organization in Service Number Screen
      | ServiceNumber | 07 |
    And Enter the Valid Till im Service Number Screen
      | ServiceNumber | 12 |
    And I clicks on "What is your service number?" in app screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to specialisation page
 #   Then I wait for 3 sec
#    And I verify following texts are displayed
#      | What is your specialisation? |
#      | Ear Nose Throat              |
#      | Dentists                     |
#      | Psychologist                 |
#      | Orthopedician                |
#      | Paediatrician                |
    And I clicks on "General Physician" in app screen
    And I click the continue button
    And I verify following text displayed in Add medicine screen
      | Add Super Specialisation |
    And Enter the Add Super Specialization Till im pulse for Experts Screen
      | ServiceNumber | MBBS |
   # And I click the continue button
    And I clicks on "Add Super Specialisation" in app screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Educational Details page
    And I verify following text displayed in Add medicine screen
      | Educational Details |
    And Enter the Degree Name in Eductaion Details Screen
      | ServiceNumber | MBBS |
    And Enter the study Name in Eductaion Details Screen
      | ServiceNumber | Denist |
    And I clicks on "Educational Details" in app screen
    And Enter the year Name in Eductaion Details Screen
      | ServiceNumber | 2012 |
    And I clicks on "Educational Details" in app screen
    And Enter the university Name in Eductaion Details Screen
      | ServiceNumber | 2020 |
    And I clicks on "Educational Details" in app screen
    And I click the continue button
    And I Enter the "Enter Hospital/Clinic Name" in "Test University" in home screen
    And I Enter the "Enter Location" in "Singapore" in home screen
    And I Enter the "Start Date" in "10" in dynamic start date Experience screen
    And I Enter the "End Date" in "10" in dynamic End date Experience screen
    And I Enter the "Start Date" in "2010" in dynamic start years Experience screen
    And I Enter the "End Date" in "2030" in dynamic End years Experience screen
    And I clicks on "Add Experience" in app screen
    And I Enter the "Enter profile title if any" in "MBBSDOCTOR" in Doctor profile screen
    And I clicks on "Add Experience" in app screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Services Offered page
    Then I wait for 3 sec
    And I verify following text displayed in Add medicine screen
      | Services Offered |
    And I Enter the "Services Offered" in "MBBSDOCTOR" in service offered screen
    And I click the continue button
    And I verify following texts are displayed
      | Achievements & Awards |
    And I Enter the "Enter title of the award" in "TEST TITLE" in home screen
    And I Enter the "Enter organisation name (Awarded by)" in "TEST TITLE" in home screen
    And I Enter the "Year" in "2020" in Achievement Award screen
    And I clicks on "Add seminar details whether you attended as a participant or as a speaker." in close keyboard screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Seminar(s) Attended page
    Then I wait for 3 sec
    And I verify following texts are displayed
      | Seminar(s) Attended |
    And I Enter the "Enter seminar title" in "TEST TITLE" in home screen
    And I Enter the "Enter Location" in "SINGAPORE" in home screen
  #  And I Enter the "Year" in "2020" in home screen
    And I Enter the "Year" in "2020" in seminars Attended
    And I click the continue button
    And I Enter the "Enter name of the Clinic/ Hospital" in "TEST TITLE" in home screen
    And I Enter the "Enter Location" in "SINGAPORE" in home screen
    And I click the continue button

  Scenario: Verify User should be able to navigate to Take a Picture page
   # Then I wait for 3 sec
#    And I verify following texts are displayed
#      | About You     |
#      | Profile Photo |
    And I clicks on "Take a Picture" in app screen
    And I give camera permission
    Then I take picture from Camera
    And I click the continue button
    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Confirm Details! |
#      | MBBS-2020-2020   |
#      | MBBSDOCTOR       |
#      | MBBS             |
#      | TEST TITLE       |
    And I scroll down
    Then I wait for 2 sec
    And I click Agree button "Terms and Conditions" confirm screen
    And I clicks on "Terms and Conditions" text in app screen

  Scenario: Verify User should be able to navigate to schedule Calendar page
    Then I wait for 5 sec
#    And I verify following texts are displayed
#      | Conversation History              |
#      | Click To Manage Your Availability |
    And I clicks on "Schedule Calendar" in app screen
    And I verify following texts are displayed
      |Calendar              |
    And I Select the Date in calendar field
#    And I click the Select Your Availability icon in calendar screen
#    And I clicks on "10:00 AM" in app screen
#    And I clicks on "Calendar" Image in app screen
#    And I clicks the conversation History icon in app screen
#








#  Scenario: Verify User should be able to navigate to Calculate BMI page
#    Then I click the Booking chat icon in My Consult Doctor
#
#
#  Scenario: Verify User should be able to navigate to  allergies page
#    And I verify following texts are displayed
#      | Do you have any allergies?                                                                                  |
#      | We need to know your allergy so that your doctor can be informed and provide you the treatment accordingly. |
#      | Common Allergies                                                                                            |
#      | Dust Mites                                                                                                  |
#      | show more                                                                                                   |
#    And I click the Dust Mites icon
#    And I click the continue button
#
#  Scenario: Verify User should be able to navigate to Confirm Details page
#    And I verify following texts are displayed
#      | Confirm Details                                                         |
#      | Thank you for sharing your details. Please confirm your details.        |
#      | Gender                                                                  |
#      | Date of Birth                                                           |
#      | Height                                                                  |
#      | Weight                                                                  |
#      | BMI                                                                     |
#      | Allergies                                                               |
#      | By clicking on Continue, you are agreeing to Pulse Terms and Conditions |
#    And I click the continue button
#    And I click the Close icon in pdf section
#   # And I click the continue button
#    And I click the continue button in confirm details screen
#
#  Scenario: Verify User should be able to navigate to General Physician page
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Mental Health     |
#      | General Physician |
#      | Ear Nose Throat   |
#      | Gynaecologist     |
#      | Psychologist      |
#    And I click the General Physician icon in select speciality screen
#
#
#  Scenario: Verify User should be able to navigate to What are the symptoms? page
#    And I Enter the "Search by Doctor name" in "Diet" in home screen
#    And I clicks on "Book Appointment" in app screen
#    And I verify following texts are displayed
#      | What are the symptoms? |
#      | No Symptom             |
#      | Headache               |
#      | Fever                  |
#    And I click the No Symptom icon in symptoms screen
#    And I click the continue button
#    And Enter the Medication name in Medications Screen
#      | Comments | yoga |
#    And I click the Plus icon in Medications screen
#    And I click the continue button
#
#  Scenario: Verify User should be able to navigate to Share with this session only page
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Share with this session only |
#    And I click share with this session only icon
#    And I click the continue button
#    And I click the continue button in confirm details screen
#    And I verify following texts are displayed
#      | Request Now  |

  #Note:
# Time slot is not visible in Request now - It is an issue . we need to implement once time slot is displaying in reqquest scree


#  Scenario: Verify User should be able to navigate to Calculate BMI page
#    Then I click the Booking chat icon in My Consult Doctor
#
#
#  Scenario: Verify User should be able to navigate to  allergies page
#    And I verify following texts are displayed
#      | Do you have any allergies?                                                                                  |
#      | We need to know your allergy so that your doctor can be informed and provide you the treatment accordingly. |
#      | Common Allergies                                                                                            |
#      | Dust Mites                                                                                                  |
#      | show more                                                                                                   |
#    And I click the Dust Mites icon
#    And I click the continue button
#
#  Scenario: Verify User should be able to navigate to Confirm Details page
#    And I verify following texts are displayed
#      | Confirm Details                                                         |
#      | Thank you for sharing your details. Please confirm your details.        |
#      | Gender                                                                  |
#      | Date of Birth                                                           |
#      | Height                                                                  |
#      | Weight                                                                  |
#      | BMI                                                                     |
#      | Allergies                                                               |
#      | By clicking on Continue, you are agreeing to Pulse Terms and Conditions |
#    And I click the continue button
#    And I click the Close icon in pdf section
#   # And I click the continue button
#    And I click the continue button in confirm details screen
#
#  Scenario: Verify User should be able to navigate to General Physician page
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Mental Health     |
#      | General Physician |
#      | Ear Nose Throat   |
#      | Gynaecologist     |
#      | Psychologist      |
#    And I click the General Physician icon in select speciality screen
#
#
#  Scenario: Verify User should be able to navigate to What are the symptoms? page
#    And I Enter the "Search by Doctor name" in "Diet" in home screen
#    And I clicks on "Book Appointment" in app screen
#    And I verify following texts are displayed
#      | What are the symptoms? |
#      | No Symptom             |
#      | Headache               |
#      | Fever                  |
#    And I click the No Symptom icon in symptoms screen
#    And I click the continue button
#    And Enter the Medication name in Medications Screen
#      | Comments | yoga |
#    And I click the Plus icon in Medications screen
#    And I click the continue button
#
#  Scenario: Verify User should be able to navigate to Share with this session only page
#    Then I wait for 3 sec
#    And I verify following texts are displayed
#      | Share with this session only |
#    And I click share with this session only icon
#    And I click the continue button
#    And I click the continue button in confirm details screen
#    And I verify following texts are displayed
#      | Request Now  |

#  Scenario: Verify User should be able to navigate to Confirm Details page
#    Then I wait for 5 sec
#    And I verify following texts are displayed
#      | Confirm Details                                                  |
#      | Thank you for sharing your details. Please confirm your details. |
#    And I click the continue button in confirm details screen
#    And I click the Grant Access in Need to access the camera icon
#    And I give camera permission
#    Then I wait for 5 sec
#    And Enter the chat with Doctor screen
#      | Comments | yoga |
#    And I click the Send icon in Chat with Doctor screen
# Time slot is not visible in Request now - It is an issue . we need to implement once time slot is displaying in reqquest screen

