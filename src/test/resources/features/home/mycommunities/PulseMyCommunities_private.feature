@my_communties_private @pulse_sg @pulse_regression @OnepulseRegression @Sanity @OPUATRegressionSG @OPUATRegressionMY
Feature: Verify Private My Communities on One Pluse App

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
   # And Logout of pulse app if user is logged in
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 3 sec
    And I click the Sign in link

  Scenario: User should be able to login on app with correct credentials using "Continue with Gmail"
    And I assign "pulse123456@mailsac.com" to variable "PULSE_EMAIL"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${login.password} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: User should be able to login on app with correct credentials using "Continue with Gmail" and Verify the Mycommunities screen
    And I click the MyCommunities icon
 #   Given User has pulse app
 #   And I clicks on "${my.communities.text}" in app screen
#    And User should be verify "${my.communities.text}" tab in Home screen
    Then I wait for 3 sec
    And I verify following texts are displayed
      | ${icon.communities} |
    And I verify the following texts "All Communities" in Screen
      | ${my.communities.text}  |
      | ${All.Communities.text} |
    Then I wait for 3 sec
#    And I verify the following texts "Communities" in Screen
#      | ${my.communities.text}  |
#      | ${All.Communities.text} |

  Scenario: Verify the Private Communities in communities screen
    And I click the Private "${All.Communities.text}" in Communties screen
    And I Enter the "e.g. Be Healthy content, Challenges etc." in "Test" in home screen
    And I Enter the "e.g. Healthy content, forum for celebrities etc." in "2020" in home new screen
    And I clicks on "Take a Picture" in app screen
    And I click the Upload Image icon
    And I give camera permission
    Then I take picture from Camera
    Then I wait for 3 sec
    And I scroll down
    And I click the continue button
    Then I click skip button in feeds screen
    And I clicks on "OK" in app screen

#  Scenario: Verify the My Communties post screen
#    Then I wait for 3 sec
#    And I clicks on "My Communities" in app screen
#    And I click the static Active icon in community screen
#    And I verify following texts are displayed
#      | TEST1   |
#      | Like    |
#      | Comment |
#      | Share   |





