@OnePulseRegression @iOSdropDownTest @dengueAlert @OPUATRegressionMY

Feature: Verify that user can access Dengue Alert feature

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
    And I assign "${login.email.id}" to variable "PULSE_EMAIL"
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 10 sec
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

#  Scenario: User should be able to access Dengue Alert screen
#    And I clicks on Dengue Alert tile
##   Add the permission grant implementation similar to "I clicks on My Environment icon" step
#    Then I verify following texts are displayed
#      |${dengueAlert.home.title}|
#      |${dengueAlert.home.description}|
#      |${dengueAlert.home.T&Cconcent}|
#      |${dengueAlert.home.aime}|
#      And User verifies the T&C link is accessible
#      |${dengueAlert.home.T&CLink}|
#      When the user accepts the T&C
#      And click on Proceed button
#      |${dengueAlert.home.proceedButto}|


#    If it is required to verify the outbreak & cases values for other countries, then repeat the Outbreak & Cases Scenarios

  Scenario: Verify the map can be expanded
    And I clicks on Dengue Alert tile
    And I click on the mapImage
    And I click on map back button

  Scenario: User should be able to vew the Dengue Outbreak - Malaysia
    Then I verify the following texts "Dengue Alert" in Screen
      | Malaysia                         |
      | Outbreaks                        |
      | ${dengueAlert.outbreak.new}      |
      | ${dengueAlert.outbreak.thisWeek} |
      | ${dengueAlert.outbreak.total}    |
      | ${dengueAlert.outbreak.deaths}   |
      | ${dengueAlert.outbreak.thisWeek} |
    Then I verify following texts are displayed
      | ${dengueAlert.outbreak.total.title} |
#    Verify the value displayed in this section matches with the value displayed in the summary section
#      Validate the dropdown value selection - Current values= Weekly (dengueAlert.outbreak.dropdownValue1)
    When I scroll down
    Then I verify following texts are displayed
      | ${dengueAlert.zonal.title}   |
      | ${dengueAlert.zonal.country} |
    #      Validate the dropdown value selection - Current values= Weekly (dengueAlert.outbreak.dropdownValue1)
    Then I verify following texts are displayed
      | ${dengueAlert.zone1} |
      | ${dengueAlert.zone2} |
      | ${dengueAlert.zone3} |
      | ${dengueAlert.zone4} |
      | ${dengueAlert.zone5} |
      | ${dengueAlert.zone6} |
    When I scroll down
    Then I verify following texts are displayed
      | ${dengueAlert.zone7}  |
      | ${dengueAlert.zone8}  |
      | ${dengueAlert.zone9}  |
      | ${dengueAlert.zone10} |
      | ${dengueAlert.zone11} |
      | ${dengueAlert.zone12} |
      | ${dengueAlert.zone13} |
      | ${dengueAlert.zone14} |
      | ${dengueAlert.zone15} |
      | ${dengueAlert.zone16} |


  Scenario: User should be able to vew the Dengue Cases - Malaysia
    When I scroll up till "${dengue.alert.map}" element displayed
    And I select "Cases" from outbreaks dropdown
    Then I verify following texts are displayed
      | ${dengueAlert.cases.new}         |
      | ${dengueAlert.outbreak.thisWeek} |
      | ${dengueAlert.cases.total}       |
      | ${dengueAlert.outbreak.deaths}   |
      | ${dengueAlert.outbreak.thisWeek} |
      | ${dengueAlert.cases.total.title} |
#    Verify the value displayed in this section matches with the value displayed in the summary section
#      Validate the dropdown value selection - Current values= Weekly (dengueAlert.outbreak.dropdownValue1)
    Then I verify following texts are displayed
      | ${dengueAlert.zonal.title}   |
      | ${dengueAlert.zonal.country} |
    When I scroll down
    #      Validate the dropdown value selection - Current values= Weekly (dengueAlert.outbreak.dropdownValue1)
    Then I verify following texts are displayed
      | ${dengueAlert.zone1} |
      | ${dengueAlert.zone2} |
      | ${dengueAlert.zone3} |
      | ${dengueAlert.zone4} |
      | ${dengueAlert.zone5} |
      | ${dengueAlert.zone6} |
    When I scroll down
    Then I verify following texts are displayed
      | ${dengueAlert.zone7}  |
      | ${dengueAlert.zone8}  |
      | ${dengueAlert.zone9}  |
      | ${dengueAlert.zone10} |
      | ${dengueAlert.zone11} |
      | ${dengueAlert.zone12} |
      | ${dengueAlert.zone13} |
      | ${dengueAlert.zone14} |
      | ${dengueAlert.zone15} |
      | ${dengueAlert.zone16} |

