Feature: Gcash Login

  Scenario: Successful login
    When user have valid credential
    Given open gcash app //test step
    And Input MPIN
    And Success login
    Then Success Login to Gcash app
