@my_communties_gmail @pulse_sg @pulse_regression @Sanity @OPUATRegressionSG @OPUATRegressionMY @ignore
Feature: Verify My Communities with Gmail functionality on One Pluse App

  Scenario: Verify the Login Functionality using "Continue with Google"
    Given User has pulse app
    And user click on "CONTINUE WITH GOOGLE" with Google button
    And I click the "Email"  in Continue with Gmail
      | Emailid  | ${pulse.gmail.email}    |
      | Password | ${pulse.gmail.password} |
    Then user should be landed home screen
    Then User should be verify "My Communities" tab in Home screen


  Scenario: Verify the My Communities Post screen
    And I click the MyCommunities icon
    And I click the community icon in MyCommunities Menu screen
    Then I wait for 3 sec
    And I click First Group in "All Communities" confirm screen
    And I click Edit icon in stay Active icon
    And Enter the post in community screen
      | POST | TEST1 |
    And Enter the post in community large text screen
      | POST | welcome |
    And I click the Post icon in create post screen
    Then I verify the following text "TEST1" in Screen
      | TEST1   |
      | welcome |



    ## Comments count is not updated properly - Issue
  Scenario: Verify the Likes and comments counts in Feeds Screen
    And I click the Post icon in My communities
    And I click the like button in Post screen
    And Verify the like count in Post screen " 1 Likes" likes
    And I click the Comment icon in feed screen
    And Enter the comments in Feeds screen
      | Comments | TEST1 |
    And I click the submit icon in feeds screen
    And Verify the comments count in Feeds screen " 0 Comments" comments
    ## Issue is there in comments counts

  Scenario: Verify the Share with Friends Functionality in Feeds screen
    And I click the share icon in Post screen
    And Verify the pop up in "Share with Friends"
    And I click the phone icon in share with friends
    And I give camera permission


  Scenario: Verify the Likes and comments counts in Favourite screen
    Then I click skip button in feeds screen
    And I click the Back icon in Stay Active screen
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
    And I click the Back icon in Stay Active screen
    And I clicks on "Category" in app screen
    And I verify following texts are displayed
      | COVID-19              |
      | Fitness               |
      | Global Awareness Days |
      | Mental Health         |
    And I clicks on "Active Ageing" in app screen
    And I clicks on "Apply" in app screen
    And I verify following texts are displayed
      | Sorry! No posts found matching your selection |
    And I click the Back icon in Stay Active screen



#  Scenario: Verify the Post counts in Main menu screen
# #   And I click the Back icon in Stay Active screen
# #   And I click the back icon in stay Active screen
#    And I click the Menu icon in social screen
#  #  And Verify the Post count in pulse member screen "2" Posts
#    And I verify following texts are displayed
#      | Followers   |
#      | Following   |
#      | Posts       |
#      | Communities |
#      | About       |
#      | TEST1       |
##      |testAutomation testAutomation |


#    And I click the Back button in Pulse Member screen
#    And I click the communities Tab
#    And I click the Write a post icon in communties tab
#    And I click the Please Select Community icon
#    And I click the static Active icon in community screen
#    And Enter the post in community screen
#      | POST  | TEST1 |
#    And Enter the post in community large text screen
#      | POST  | welcome |
#    And I click the Post icon in create post screen
#    Then verify the communities in "My Communities" tab

#  Scenario: Verify the Post details should be displayed in Feed screen
#    And I click the Feeds icon in My communities
#   # And Verify the post comments in Feeds screen "0 minute ago"

#  Scenario: Verify the Likes and comments counts in Feeds Screen
#    And I click the like button in feeds screen
#    And Verify the like count in Feeds screen "1" likes
#    And I click the Comment icon in feed screen
#    And Enter the comments in Feeds screen
#      | Comments  | TEST1 |
#    And I click the submit icon in feeds screen
#    And Verify the comments count in Feeds screen "1" comments
#
#  Scenario: Verify the Share with Friends Functionality in Feeds screen
#    And I click the share icon in feeds screen
#    And Verify the pop up in "Share with Friends"
#    And I click the phone icon in share with friends
#    And I give camera permission
#    And Verify the share with friends in "No Email Contacts"
###
#  Scenario: Verify the Likes and comments counts in Favourite screen
#    Then I click skip button in feeds screen
#    And I click the star icon in feeds screen
#    And I click Favorites icon
#    And Verify the like count in Feeds screen "1" likes
#    And Verify the comments count in Feeds screen "1" comments
#
#  Scenario: Verify the Likes and commnets counts in Stay Active screen
#    And I click the communities Tab
#    And I click the Joined button in Communties tab
#    And Verify the like count in Feeds screen "1" likes
#    And Verify the comments count in Feeds screen "1" comments
#
#  Scenario: Verify the Post Functionality in Stay Active screen
#    And I click Edit icon in stay Active icon
#    And I click the static Actives icon in community screen
#    And I click the Camera icon in create post screen
#    And I click the Upload Image icon
#    And I give camera permission
#  #  And I take a photo from camera
#    And Enter the post in community screen
#      | POST  | TEST1 |
#    And Enter the post in community large text screen
#      | POST  | welcome |
#    And I click the Post icon in create post screen
#
#
#  Scenario: Verify the Post counts in Main menu screen
#    And I click the back icon in stay Active screen
#    And I click the Menu icon in social screen
#    Then I wait for 9 sec
#    And Verify the Gmail login Post counts in Menu screen
#    Then I verify the following text "Posts" in Screen
#      |Posts |
#      |Communities |
#      |About              |
#
#
#  Scenario: Verify the communties Functionality in Main menu screen
#    And I click the community icon in MyCommunities Menu screen
#    Then I verify the following text "Joined (1)" in Screens
#      |Joined (1) |
#      |Communities |
#      |About              |
#    And I verify following texts are displayed
#      |Joined |