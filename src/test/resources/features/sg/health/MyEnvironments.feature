@sg_myenvironment @OnepulseRegression @pulseRegression @OPUATRegressionSG

Feature: Verify that user can view air quality details under My Environment screen


   Scenario: Verify that user can view previous air quality details under My Environment Home page
    Given User has pulse app
  #  And user click on "CONTINUE WITH GOOGLE" with Google button
  #  And I click the "Email"  in Continue with Gmail
  #    | Emailid  | ${facebook.text} |
  #    | Password  | pulsesgqa@123 |
     And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
     When I navigate to login page
     When user enters credentials
       | UserName | ${PULSE_EMAIL} |
       | Password | ${Password.text}       |
     And User clicks on signin button
     Then I wait for 10 sec
     And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed home screen
    When I clicks on Health button
#  Intermittently the code is unable to locate My env due to the Health page scrolling
    And I clicks on My Environment icon
    Then User must be landed in My Environment Home Page
    When User clicks on Previous Air quality button
    Then User can view "Previous" Air quality search screen
    When User clicks on "Swipe Up for Details" button to view the Previous day air quality details
    Then User can see the "Previous" Air Quality Details
    When User clicks on "Swipes Down To Close" button to close the details


  Scenario: Verify that user can view Current air quality details under My Environment Home page
    And User clicks on "Back" icon from "Previous Air Quality" screen to move to My Environments HomePage
    Then User must be landed in My Environment Home Page
    When User clicks on Current Air quality button
    Then User can view "Current" Air quality search screen
    When User clicks on "Swipe Up for Details" button to view current day air quality details
    Then User can see the "Current" Air Quality Details
    When User clicks on "Swipes Down To Close" button to close the details


  Scenario: Verify that user can view air quality details  for next few days under My Environment Home page
    And User clicks on "Back" icon from "Current Air Quality" screen to move to My Environments HomePage
    Then User must be landed in My Environment Home Page
    When User clicks on "How is my air quality over the next few days" icon in Environments Home Page
    Then User can view "Forecast" Air quality search screen
    When User clicks on "Swipe Up for Details" button to view current day air quality details
    Then User can see the "ForeCast" Air Quality Details
    When User clicks on "Swipes Down To Close" button to close the details


  Scenario: Verify that user can access and view Neighbourhood air quality details under My Environment Home page
    And User clicks on "Back" icon from "Next Few Days Air Quality" screen to move to My Environments HomePage
    Then User must be landed in My Environment Home Page
    When User clicks on My Neighbourhood air icon in Home Page
    Then User can view "Heat Map" Air quality search screen
#    When User clicks on "Swipe Up for Details" button to view current day air quality details
#    Then User can see the "Heat Map" Air Quality Details
#    When User clicks on "Swipes Down To Close" button to close the details


  Scenario: Verify that user can access and view Fires nearby under My Environment Home page
    And User clicks on "Back" icon from "Neighbourhood Air Quality" screen to move to My Environments HomePage
    Then User must be landed in My Environment Home Page
    When User clicks on Fires NearBy icon in Home Page
    Then User can view "Fires Nearby" Air quality search screen
    When User clicks on "Swipe Up for Details" button to view current day air quality details
#    Then User can see the "Fires Nearby" Air Quality Details
    When User clicks on "Swipes Down To Close" button to close the details


  Scenario: Verify that user can view effects of the poor environment and upcoming activities under My Environment Home page
    And User clicks on "Back" icon from "Fires Nearby" screen to move to My Environments HomePage
    Then User must be landed in My Environment Home Page
    When User clicks on "Why is it important to monitor my environment" icon in environment Home Page
    Then User can view short term and long term effects screen


#     Scenario: Verify that User can view coming soon activities under My Environment Home
#    And User clicks on "Back" icon from "Effects of Poor Air Quality" screen to move to My Environments HomePage
#    Then User must be landed in My Environment Home Page
#    Then User can see the upcoming air quality check programs