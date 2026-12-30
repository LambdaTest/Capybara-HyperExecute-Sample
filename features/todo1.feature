Feature: Add to Todo list functionality;

Background:
  Given I am on the to-do app

  Scenario: Add Todo List With Playground
    When I click on first item
    When I click on second item
    When I add new item "New item to the list"
    Then I should see new item in list "New item to the list"
    Then the first two items should be checked
    Then I should reopen the To-do app
