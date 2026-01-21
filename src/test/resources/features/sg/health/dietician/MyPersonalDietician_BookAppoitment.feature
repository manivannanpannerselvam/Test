@BookAppointment
Feature: Verify My Personal Dietician Book Appointment functionality on one pulse App

  Scenario: Verify User should be able to navigate to Home screen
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
    #And I click the pulsemate pop up in Customerconnect screen

  Scenario: Verify Confirm Details screen should be displayed
    Then I click the Health icon in Home screen
    Then I click the Book Appointment in My Physical Dietician
    And I verify following texts are displayed
      | Confirm Details                                                  |
      | Thank you for sharing your details. Please confirm your details. |
      | Gender                                                           |
      | Height                                                           |
      | Weight                                                           |
      | BMI                                                              |
    And I click the continue button in confirm details screen

  Scenario: Verify User should be able to Book the appointment for Doctor
    Then I wait for 3 sec
    And I verify following texts are displayed
      | Profile          |
      | Chat             |
      | Book Appointment |
    And I click the Book Appointment in Select Dietician screen

  Scenario: Verify User should be able to choose the correct session
    Then I wait for 3 sec
    And I verify following texts are displayed
      | Share with this session only |
    And I click share with this session only icon
    And I click the continue button

  Scenario: Verify User should be able to upload the documents
    Then I wait for 2 sec
    And I verify following texts are displayed
      | Do you want to share your prior consultation reports and notes with the expert? |
    And I clicks on "Upload" in app screen
    And I verify following texts are displayed
      | Camera  |
      | Library |
      | Cancel  |
    And I clicks on "Cancel" in app screen


  Scenario: Verify User should be able to enter the document name and Description properly
    And I clicks on "Upload" in app screen
    And I clicks on "Camera" in app screen
    And I give camera permission
    Then I take picture from Camera
    And Enter the Name of your file in upload Document
      | Comments    | TestFile |
      | Description | TestFile |
    And I clicks on "Save" in app screen
    And I click the continue button

  Scenario: Verify User should be able to see the all data in confirm Details screen
    And I verify following texts are displayed
      | Confirm Details                                                  |
      | Thank you for sharing your details. Please confirm your details. |
      | Gender                                                           |
      | Height                                                           |
      | Weight                                                           |
      | BMI                                                              |
    And I click the continue button in confirm details screen


    # AVAILABLE SLOTS ARE NOT DISPLAYED IN TIME SLOT SCREEN

  Scenario: Verify User should be able to choose the slot time
    And I verify following texts are displayed
      | Request Now |
    And I clicks on "Request Now" in app screen

