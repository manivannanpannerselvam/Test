@MyEvent @OnePulseRegression @pulseRegression @OPUATRegressionSG @OPUATRegressionMY
Feature: Verify MY Event channel functionality on one pulse App

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${onepulse.events.user}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
   Then I change the country as required on registration page
    Then I wait for 5 sec
    Then I change the language as required on registration page
    And I click the Sign in link

  Scenario: login to the app with correct credentials using "Continue with Email"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    And I wait for 5 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: Verify MyEvent Functionality in Home screen
    And I click the MyEvent icons
    And I wait for 5 sec
    And I verify following texts are displayed
      | You do not have any events enrolled yet            |
      | Please choose from the open events and get started |

  Scenario: Verify Open Events tab
    And I click the Open Events icon
    And I verify following texts are displayed
      | There are no events available at the moment |
      | Stay tuned for events on health and fitness |

  Scenario: Verify Events Archive tab
    And I click the Events Archive icon
    And I verify following texts are displayed
      | You do not have any events in your archive. |

#  Commenting the scenarios as the option to create events is currently not available in OP builds - 16/04/2021
#  Scenario: Verify create an Event screen with valid Details
#    And I click the MyEvent Plus Icons
#    And I verify following texts are displayed
#      | Event Name |
#      | Host Email |
#      | Category   |
#      | Start Date |
#      | End Date   |
#    And I click the End Date in Time icons
#    And I click the Done icon
#    And I click the start date in Time icon
#    And I click the Done icon
#    And I click the camera icon in Create event screen
#    And I give camera permission
#    Then I take picture from Camera
#    And Enter the Event name in event screen
#      | Comments | TEST1 |
#    And Enter the Host Email in event screen
#      | Comments | manipinnai238@gmail.com |
#    And I click the start Date in Event screen
#    And I click the Done icon
#    And I click the End Date in Event Screen
#    And I click the Done icon
#    And Enter the Description in event screen
#      | Comments | TEST1 |
#    And I scroll down
#    And I click the Create Event icon in Event screen
#
#  Scenario: Verify Create Event confirmation pop up screen
#    And I verify following texts are displayed
#      | An event has been created successfully. Please procceed to invite members to the event. |
#      | OK                                                                                      |
#    And I click the Ok button in Event screen
#
#  Scenario: Verify Create Event confirmation pop up screen
#    And I click the back button in Invite Icon
#    And I verify following texts are displayed
#      | Please invite at least 1 user                                          |
#      | Or your event will get deleted on going back. Do you want to continue? |
#      | Continue                                                               |
#      | Cancel                                                                 |

