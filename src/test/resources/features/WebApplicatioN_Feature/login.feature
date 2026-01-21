@TestWeb
Feature: Verify login functionality  todos



  @ignore
  Scenario: Automate the Github URL in local server
    When Verify the githubs login usernames
    And  Verify the "linux" repository name in Github screen
    And  Verify the "122k" Numberofstars in Github screen
    And  Verify Number of Branch in one Repository
    And  Verify Release coount in one Repository


  @ignore
  Scenario: Automate the Github URL in local server
    When Verify the githubs second repository in github screen
    And  Verify the "libdc-for-dirk" repository name in Github screen
    And  Verify the "131" Numberofstars in Github screen
    And  Verify Number of Branch in one Repository
    And  Verify Release coount in one Repository


  Scenario: Verify the Fitness Play items
    Given Execute the Fitness cms data


#  Scenario Outline:: Verify the clear Completed "<todos>" items
#    Given I Launch the Application "${app.url}"
#    And   I Enter the Name "<todos>" in todos screen
#    And   Verify the Name "<todosList>" in todos screen
#    And I click the submit button in todos screen
#    And I click the "<buttons>" in todos screen
#
#
#    Examples:
#      | todos | todosList | buttons         |
#      | Test  | Test      | Clear completed |
#      | 123   | 123       | Clear completed |
#      | Login | Login     | Clear completed |

  @ignore
  Scenario Outline:: Verify the todos Active items
    Given I Launch the Application "${app.url}"
    And   I Enter the Name "<todos>" in wikipedia screen
    And   Verify the Name "<todosList>" in wikipedia screen
    And   I click the "<buttons>" in todos screen
    And   Verify the Name "<todosList>" in wikipedia screen


    Examples:
      | todos | todosList | buttons |
      | Test  | Test      | Active  |
      | 123   | 123       | Active  |
      | Login | Login     | Active  |

  @ignore
  Scenario Outline:: Verify the Todos Completed Items
    Given I Launch the Application "${app.url}"
    And   I Enter the Name "<todos>" in wikipedia screen
    And   Verify the Name "<todosList>" in wikipedia screen
    And I click the submit button in contact us screen
    And   I click the "<buttons>" in todos screen
    And   Verify the Name "<todosList>" in wikipedia screen


    Examples:
      | todos | todosList | buttons   |
      | Test  | Test      | Completed |
      | 123   | 123       | Completed |
      | Login | Login     | Completed |

  @ignore
  Scenario Outline:: Verify the Todos All Items
    Given I Launch the Application "${app.url}"
    And   I Enter the Name "<todos>" in wikipedia screen
    And   Verify the Name "<todosList>" in wikipedia screen
    And I click the submit button in contact us screen
    And   I click the "<buttons>" in todos screen
    And   Verify the Name "<todosList>" in wikipedia screen


    Examples:
      | todos | todosList | buttons |
      | Test  | Test      | All     |
      | 123   | 123       | All     |
      | Login | Login     | All     |


    @ignore
  Scenario Outline:: The completed items list should be empty if there are no active items in the to-dos list.
    Given I Launch the Application "${app.url}"
    And   I Enter the Name "<todos>" in wikipedia screen
    And   Verify the Name "<todosList>" in wikipedia screen
    And   I click the "<buttons>" in todos screen


    Examples:
      | todos | todosList | buttons   |
      | Test  | Test      | Completed |
      | 123   | 123       | Completed |
      | Login | Login     | Completed |




#    And i Select the language ane verify the language
#    And I click the "<Language>" in wikipedia screen
#    And Verify the "<Language name>" in wikipedia screen

  @ignore
  Scenario: Automate the wikipedia1111 link
    Given I Launch the Application "${app.url}"
    And i Select the language ane verify the language

#
#   Examples:
#         | Language  | Language name   |
#         | Arabic    | عرض المصدر      |
##      | Bangla    | উৎস দেখুন       |
##      | Bulgarian | Преглед на кода |
#   #   | Danish     | Vis kilden      |
#      | German     | Quelltext anzeigen |
#      | Estoniansss   | Vaata lähteteksti  |

  @ignore
  Scenario: Automate the Github URL in local server
    Given I Launch the Application "${app.url}"
    When Verify the githubs second repository in github screen
    And  Verify the "libdc-for-dirk" repository name in Github screen
    And  Verify the "132" Numberofstars in Github screen
    And  Verify Number of Branch in one Repository
    And  Verify Release coount in one Repository

  @ignore
  Scenario Outline:   Automate the Hollywood name list
    Given I Launch the Application "${app.url}"
    And   I Enter the Name "<Name>" in wikipedia screen
    And   Verify the Name "<NameList>" in wikipedia screen
    And   Verify the Date of Birth "<DateofBirth>" in wikipedia screen
    And   Verify the spouse name "<spouseName>" in wikipedia screen

    Examples:
      | Name        | NameList                | DateofBirth     | spouseName  |
      | Ajith Kumar | Ajithkumar Subramaniam  | 1 May 1971      | Shalini     |
      | Manivannan  | S. Manivannan Rajagopal | 31 July 1953    | Raghuvannan |
      | Suriya      | Saravanan Sivakumar     | 23 July 1975    | Jyothika    |
      | Jyothika    | Jyothika Sadanah        | 18 October 1977 | Suriya      |
      | Sivakumar   | Palaniswamy             | 27 October 1941 | Suriya      |




#  Scenario: verify default and sample text on HR registration page
#    Given I Launch the Application "${app.url}"
#    Given I generate random number and assign to variable "RANDOM_NUMBER"
#    And I assign "${hr.registration.email.subject}" to variable "EMAIL_SUBJECT"
#    Given I assign "${hr.registration.email.from}" to variable "EMAIL_FROM"
#    And I assign "testempautomation1-${email.id}@mailinator.com" to variable "HR_Contact_Email"
#    Then I wait 20 sec in the HR portal page
#    Given I read hr registration email from "${HR_Contact_Email}" in Mailinator and get "${hr.registration.link}" link value in global variable
#   # And I launch the HR registration URL



 #   Given I Launch the Application "${app.url}"
  #  Given Launch HR portal
#    Given User has pulse app
#    And   I enter the in pulse App
  #