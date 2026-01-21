@my_communties @pulse_sg @pulse_regression @OnepulseRegression @Sanity @OPUATRegressionSG @OPUATRegressionMY
Feature: Verify My Communities on One Pluse App

  Scenario: Launch the app and select the country as per specified lbu
    Given User has pulse app
  #  And Logout of pulse app if user is logged in
    And user click on "CONTINUE WITH EMAIL" with Email button
    Then I change the country as required on registration page
    Then I wait for 3 sec
    And I click the Sign in link

  Scenario: User should be able to login on app with correct credentials using "Continue with Gmail"
    And I assign "${onepulse.login.global.id}" to variable "PULSE_EMAIL"
    Given I select the language option on toggle bar as required on login page
    When user enters credentials
      | UserName | ${PULSE_EMAIL}    |
      | Password | ${pulse.password} |
    And User clicks on signin button
    Then I wait for 10 sec
    And I enter OTP in one pulse app for user email "${PULSE_EMAIL}"
    Then user should be landed to "Home" screen

  Scenario: User should be able to login on app with correct credentials using "Continue with Email" and Verify the Mycommunities screen
  #  Given User has pulse app
    Then I wait for 6 sec
#    And User should be verify "${my.communities.text}" tab in Home screen
    And I click the MyCommunities icon
    Then I wait for 6 sec
    And I verify following texts are displayed
      | ${icon.communities} |
    And I verify the following texts "All Communities" in Screen
      | ${my.communities.text}  |
      | ${All.Communities.text} |

  Scenario: Leave the community if already joined
    And I clicks on "${my.communities.text}" in app screen
    And I scroll down
    When I click on joined community three dots menu icon
    And I click on leave button for joined community

#
  Scenario: Verify the All Communities Post screen
    Then I wait for 5 sec
    And I clicks on "${All.Communities.text}" in app screen
    And I click the Join button in Communties tab
    And I click the static Active icon in community screen
    And I click Edit icon in stay Active icon
    And Enter the post in community screen
      | POST | TEST1 |
    And Enter the post in community large text screen
      | POST | welcome |
    And I click the Post icon in create post screen
    Then I verify the following text "TEST1" in post Screen
      | TEST1   |
      | welcome |

  Scenario: Verify the Likes and comments counts in All communities tab
    And I click the Post icon in My communities
    And I wait for 5 sec
    And I click the like button in Post screen
    And Verify the like count in Post screen " 1 Likes" likes
    And I click the Comment icon in feed screen
    And Enter the comments in Feeds screen
      | Comments | TEST1 |
    And I click the submit icon in feeds screen
    And Verify the comments count in Feeds screen " 0 Comments" comments

  Scenario: Verify the Share with Friends Functionality in All communities tab
    And I click the share icon in Post screen
    And Verify the pop up in "Share with Friends"
    And I click the phone icon in share with friends
    And I give camera permission


  Scenario: Verify the Post Functionality in All communities
    Then I click skip button in feeds screen
    Then I wait for 2 sec
    And I click the Back icon in Stay Active screen
    Then I wait for 3 sec
    And I click Edit icon in stay Active icon
    And I click the Camera icon in create post screen
    And I click the Upload Image icon
    And I give camera permission
    Then I take picture from Camera
    And Enter the post in community screen
      | POST | TEST1 |
    And Enter the post in community large text screen
      | POST | welcome |
    And I click the Post icon in create post screen

  Scenario: Verify the Category list and search feature
 #   And I click the Back icon in Stay Active screen
    Then I wait for 15 sec
    And I clicks on "${category.text}" in app screen
    And I verify the following texts "Category" in Screen
      | COVID-19              |
      | Fitness               |
      | Global Awareness Days |
      | Mental Health         |
    And I clicks on "Mental Health" in app screen
    And I clicks on "${apply.button}" in app screen
    And I verify following texts are displayed
      | ${no.post.found.text} |
    And I click the Back icon in Stay Active screen

  Scenario: Leave the community if already joined
    And I clicks on "${my.communities.text}" in app screen
    And I scroll down
    When I click on joined community three dots menu icon
    And I click on leave button for joined community

