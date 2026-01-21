@MydocDocsDownload @OnePulseRegression @pulseRegression
Feature: Verify User should be able to Download as PDF Files & Validate the details in downloaded Mydoc Documents.

  Scenario:Verify User should be able to navigate to Consultation Summary and see all available Files
    Given User has pulse app
    And I assign "${onepulse.login.id.mydoc}" to variable "PULSE_EMAIL"
    When I navigate to login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL} |
      | Password | Pas$1234       |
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
    Then I wait for 8 sec
    And I verify following texts are displayed
      | All My Files         |
    Then User verify following documents are displayed in All My Files Screen
      | Referral-11th-January-2021-KJRYIP3Q2BRB.pdf     |
      | Prescription-11th-January-2021-KJRYHM3H2BRB.pdf |
      | eMC-11th-January-2021-13980.pdf                 |

  Scenario:Verify User should be able to download eMC Document
    And I click on emc attachment
    And I click on download button for attachments
    And I download "${EMC_FILE_NAME}" pdf file from phone to local machine

  Scenario:Verify User should be able to verify the eMC details in downloaded PDF file
    Then I verify following details are displayed in PDF File "${EMC_FILE_NAME}"
      | Medical Certificate |
      | ${NRIC_NUMBER}      |
      | ${DOCTOR_NAME}      |
      | ${FIRST_NAME}       |
    Then I close the file attachment

  Scenario:Verify User should be able to download Prescription Document
    Then I open the Prescription
    And I click on download button for attachments
    And I download "${PRE_FILE_NAME}" pdf file from phone to local machine

  Scenario:Verify User should be able to verify the Prescription details in downloaded PDF file
    Then I verify following details are displayed in PDF File "${PRE_FILE_NAME}"
      | ${FIRST_NAME}                      |
      | ${NRIC_NUMBER}                     |
      | ${PRESCRIPTION_DOCTOR_NAME}        |
      | ${PRESCRPTION_NUMBER}              |
    Then I close the file attachment

  Scenario:Verify User should be able to download the Referral Document
    Then I open the referral
    And I click on download button for attachments
    And I download "${REF_FILE_NAME}" pdf file from phone to local machine

  Scenario:Verify User should be able to verify the Referral details in downloaded PDF file
    Then I verify following details are displayed in PDF File "${REF_FILE_NAME}"
      | ${EPISODE ID}                   |
      | ${NRIC_NUMBER}                  |
      | ${PRESCRIPTION_DOCTOR_NAME}     |
      | ${REFERRAL_NUMBER}              |
    Then I close the file attachment
    And I click on Consultation Summary back button
    And I logout from onepulse app