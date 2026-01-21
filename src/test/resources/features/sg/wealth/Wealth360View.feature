@Wealth360ViewProduct @OnePulseRegression @pulseRegression @wealth
Feature: Verify User can use the wealth channel 360 View functionality

  Scenario: Verify the Login Functionality using "Continue with Google"
    Given User has pulse app
    And user click on "CONTINUE WITH GOOGLE" with Google button
    And I click the "Email"  in Continue with Gmail
      | Emailid  | ${facebook.text} |
      | Password | pulsesgqa@123    |
    Then user should be landed home screen
    #Then I handle the pulse mate popup

  Scenario: Verify User should be able to see the wealth screen options
    Then I navigate to wealth screen
    And I verify following texts are displayed
      |Wealth Channel                        |
    #  |Learn Investing Basics                |
      |Wealth                                |
    #  |Care about your finances              |

  Scenario: Verify User can navigate to wealth 360 view page
    Then I navigate to finances wealth screen
    Then I click wealth view get started button

  Scenario: Verify User should be able to see the wealth 360 view screen options
    And I verify following texts are displayed
      |360 View is a tool that delivers a complete and visible view of your assets.                        |
      |It enables you to better understand and manage your finances.                                       |
      |How will 360 View benefit my assets?                                                                |
      |Identify and control financial risks that arise from certain investment.                            |
      |Get professional suggestion for your assets from your exclusive consultant.                         |
      |Keep tabs on all of your policies anytime anywhere.                                                 |
      |Where Can I Start?                                                                                  |

  Scenario: Verify User should be able to see the wealth 360 view screen recommended topics
    Then I scroll down
     And I verify following texts are displayed
      |Make sure you have policies first, or you can talk to the consultant if you are interested in the solutions suggested for you.|
      |Explore Solutions                        |
    #  |Manage the unexpected                    |
      |Also Relevant for You                   |

  Scenario: Verify User should be able to see wealth 360 view registration confirmation screen details
    Then I scroll down
    And I verify following texts are displayed
      |By submitting the information below, I confirm that I would like to display the details of my existing policy(ies) with Prudential on this platform.|
      |First Name                  |
      |Last Name                   |
      |Date of Birth               |
      |Last 4 Digits of NRIC       |
      |Submit                      |
    Then I navigate back to wealth products page

  #Scenario: Verify User should be able to select the wealth products
  #  And I select the wealth "${wealth.selected.product}" product
  #  And I verify following texts are displayed
  #    |Manage the unexpected                                              |
  #    |Prudential’s suite of PRUShield* and supplementary plans complement MediShield Life (national health insurance plan) by providing more comprehensive medical coverage with options that suit budgets and healthcare needs. |
  #    |Key Benefits                                                       |
  #    |High annual coverage of up to S$1.2 million.                       |
  #    |Lifetime guaranteed renewability of plan.                          |
  #    |Pre-hospitalisation coverage for up to 180 days                    |
  #    |Post-hospitalisation coverage for up to 365 days.                  |
  #    |Wide choice of private and restructured hospitals.                 |
  #    |Not interested                                                     |
  #    |I'm interested                                                     |

  #Scenario: Verify User should be able to see Call me back option after selected interested button
  #  And user click on "I'm interested" button
  #  And I verify following texts are displayed
  #    |Call me back            |

  #Scenario: Verify User should be able to see option list after selected Not Interested option
  #  And user click on "Not interested" button
  #  And I verify following texts are displayed
  #    |I have a similar coverage already            |
  #    |I have invested in a similar product already |
  #    |I don’t need it for now                      |
  #    |I don’t understand what it is                |
  #    |Simply not interested                        |
  #  And user click on "Manage the unexpected" button
  #  And user click on "< Manage the unexpected" button