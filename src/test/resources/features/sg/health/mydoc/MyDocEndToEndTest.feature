@MyDocEndToEndTest @OnepulseRegression
Feature: Verify MyDoc functionality on Pulse Health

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
   # Then I wait for 45 sec
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then I wait for 5 sec
    And I enter the "mobile number" in welcome to pulse
      | mobileNumber | 81069586 |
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
    And I click "${reg.tracker.connect}" button on the app
    And I see that "Welcome to Pulse" text is displayed
    And I click the continue button
    And I see that fitness subscription exclusive offers screen is displayed
    And I click on close icon
    And I enter NRIC number last 4 digits "122F"
    #And I click the continue button
    Then I click skip buttons
    Then user should be landed home screen
    Then I clicks on Health button
  #  And I click the pulsemate pop up in Customerconnect screen

    Examples:
      | EMAIL                               |
      | taf-${RANDOM_NUMBER}@mailinator.com |


  Scenario: Verify the online consultation screen user fields
    Then I navigate to online consultation screen
    Then user verify the following texts are displayed on "Online Consultation" registration page
     ##Gender and DOB validation in below step is not covered for IOS due to locator issue
      |Online Consultation      |
      |First Name / Given Name  |
      |Last Name / Family Name  |
      |Email                    |
      |County of Residence      |
  #  Then I select gender and date of birth for newly registered user
    And I scroll down


  Scenario:Verify the online consultation screen user fields after swipe down
    And I scroll down
    Then user verify the following texts are displayed on "Online Consultation" registration page
     # |Address (city)          |
      |Address (zipcode)        |
      |NRIC/FIN                 |
      |NRIC/FIN Image           |
      |Phone                    |

  Scenario: Verify User should be able to enter address and zipcode
    Then I enter "${address}" and "${zipcode}"

  Scenario: Verify User should be able to upload NRIC Image in Online Consultation screen
    Then I wait for 5 sec
    Then I enter the mandatory fields "${NRIC}"
    Then I verify the "${phonenumber}" and proceed with "${otp}"

  Scenario: Verify User should be presented with the symptoms checker questions log
    And I verify following texts are displayed
      |Choking                                 |
      |Breathing difficulty                    |
      |Chest pain                              |
      |Weakness in arms or legs                |
      |Speech difficulty                       |
      |Loss of consciousness                   |
      |Suicidal or homicidal thoughts          |
      |Seizures                                |
      |Bleeding                                |
      |Severe pain                             |
      |Confusion and/or hallucinations         |
      |Broken bones                            |

  Scenario: Verify User can able to chat with chatbot symptoms checker
    When Handle Emergency symptoms questions for doctor consult

  Scenario: Verify User should be presented with the sample text on the Medical Profile screen as a first time user
    And Verify Medical Profile screen is displayed
    And Verify the Sample Text on the text fields of the Medical Profile
      | Allergies                | Enter 'None' if no allergies          |
      | Medical Conditions       | Enter 'None' if no medical conditions |
      | Medications              | Enter 'None' if no medications        |

  Scenario: Verify User should be able to create the medical profile
    When I enter Medical Profile details as below
      | Allergies                | None         |
      | Medical Conditions       | None         |
      | Medications              | None         |
      | EmergencyContact Name    | Pulse QA     |
      | Emergency Contact Name   | Pulse        |
      | Emergency Contact Number | 98066613     |
    And I click on Medical Profile Continue button

  Scenario: Verify User should be able to see the payment screen fields
    And I verify following texts are displayed
      |Payment                                 |
      |Teleconsultation                        |
      |Payment Method                          |
      |Credit/Debit Card                       |
      |Voucher                                 |
      |The fee covers a video consultation..   |
      |The cost of medication is not included. |
      |When will I be charged?                 |
      |The amount will be charged to your card after the video consultation concludes.|
      |Total Amount                            |
    Then I read the amount and stored into variable "PAYMENT_AMOUNT"
    And I click on Continue button

  Scenario: Verify User should be able enter the card details

    When I click on Add New Card button
    Then user verify add card details screen fields
      |Pay with card                                 |
      |Card Number                                   |
    And I enter Card details as below
      | Card Number             | 4111 1111 1111 1111 |
      | Expiration Date         | 0822                |
      | Card Number Android     | 4111 1111 1111 1111 |
      | Expiration Date Android | 08 / 22             |
    And I click on Confirm Payment Method button
    Then I wait for 10 sec

  Scenario: Verify User should be able see the added card successfully
    Then I verify the my card added successfully

  Scenario: Verify User should be able to start online pre consultation
    And I response to the pre consultation questions
      | firstResponse  | Feverish       |
      | secondResponse | Couple of days |
    And I verify following texts are displayed
      |What concerns or questions do you have for the doctor?                                 |
      |Feverish                                                                               |
      |How long has this been a concern?                                                      |
      |Couple of days                                                                         |
      |Any further details you would like to add?                                             |
    Then verify user should be prompted to select No or Yes options to type further details
    Then I click on No button
    Then I wait for 5 sec
    And I verify following texts are displayed
      |Please Note|
      |Make sure you are in an area where your device has good internet connectivity.|
      |Once the request for consultation is sent, it cannot be recalled or cancelled.|
      |The Average wait time for a consultation to start is 10-20 minutes.           |
      |Please ensure that the notification function is switched on to ensure you get appointment confirmation, reminder and alerts from the doctor and medical concierge.|
    Then I wait for 5 sec
    Then I click on submit button
    And I verify following texts are displayed
      |Request sent! We will notify you when your doctor confirms the request.|

  Scenario: Verify User should be able see the allocated doctor details
    Then I wait for 5 sec
    And I click on MyDoc Back button
    When I access health Consultation Summary
    #Assigned doctor name validation in below step is not covered for IOS due to locator issue
    And I click on Consultation History and get assigned doctor name into variable "DOCTOR_NAME"

  #Scenario: Verify User should be able see doctor accepted the appointment alert message
  #  And I login to MyDoc using api with doctor credentials
    #And I move app to background
  #  And Doctor accepts the appointment for the patient "${PULSE_EMAIL}"

    #Then I verify doctor received the "image" using MyDoc API
    #Then I send the image to the doctor
    #Then I wait for 5 sec





