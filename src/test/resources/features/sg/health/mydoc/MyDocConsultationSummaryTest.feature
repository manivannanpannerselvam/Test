@OnePulseRegression @MydocConsultationSummary @pulseRegression
Feature: Verify MyDoc doctor consultation Summary on Pulse Health & Wealth app
  1. Verify Consultation History Screen
  2. Verify All My Files Documents
  3. Verify User able to Complete Mydoc Journey Without Mydoc Registration (Existing user)

  Scenario:Verify User should be able to navigate to Consultation Summary and see all available Files
    Given User has pulse app
    And I assign "${onepulse.login.id.mydoc}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password |  Pas$1234       |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen
    When I navigate to medical records screen
    Then User verify following texts are displayed in medical records screen
      | Consultation History |
      | All My Files         |
    When I click on Consultation History link
    And I verify following texts are displayed
      | Consultation History |
    And I click on Consultation History screen back button

  Scenario:Verify User should be able to see the Referral,Prescription and eMC Documents
    When I click on All My Files link
    And I verify following texts are displayed
      | All My Files         |
    Then User verify following documents are displayed in All My Files Screen
      | ${REF_FILE_NAME}     |
      | ${PRE_FILE_NAME}     |
      | ${mc.file.name}      |
    And I click on Consultation Summary back button
    Then I scroll down
    Then I scroll down
    Then I navigate to online consultation screen for mydoc registration

  Scenario: Verify User should be presented with the Mydoc Chat bot questions log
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

  Scenario:Verify User can able to chat with Mydoc Chat bot
    When Handle Emergency symptoms questions for doctor consult
    And Verify Medical Profile screen is displayed

  Scenario: Verify User should be able to update the medical profile for registered user
    When I enter Medical Profile details as below
      | Allergies                | None         |
      | Medical Conditions       | None         |
      | Medications              | None         |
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

  Scenario: Verify User should be able to select payment with existing added card
    Then I wait for 10 sec
    When I select the confirm payment using already added card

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
    And I scroll up
    And I scroll up
    When I access health Consultation Summary
    #Assigned doctor name validation in below step is not covered for IOS due to locator issue
    And I click on Consultation History and get assigned doctor name into variable "DOCTOR_NAME"

