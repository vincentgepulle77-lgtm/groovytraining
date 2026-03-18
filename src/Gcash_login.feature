Feature: Gcash Login

  Scenario: Successful login
    When user have valid credential
    Given open gcash app //test step
    And Input MPIN
    Then Success Login to Gcash app
