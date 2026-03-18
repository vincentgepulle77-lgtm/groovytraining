Feature: User Login
  As a registered user
  I want to log into my account
  So I can access my dashboard

  Background:
    Given the user has the GCash app installed
    And the user is on the GCash login screen

  Scenario: Successful Login using valid MPIN
    When the user enters a registered mobile number
    And the user enters a valid OTP
    And the user enters a valid MPIN
    Then the user is redirected to the dashboard

  Scenario: User logs in with an unregistered mobile number after switching account
    Given the user chooses to use a different mobile number
    When the user enters an unregistered mobile number
    And the user enters a valid OTP
    Then the user is redirected to the registration page

  Scenario Outline: Login fails when MPIN is invalid
    When the user enters a registered mobile number
    And the user enters a valid OTP
    And the user enters an "<invalid_mpin>"
    Then the message "<error_message>" is displayed
    And the user remains on the login screen

    # Attempt column is for tracking retries
    Examples:
      | attempt | invalid_mpin | error_message            |
      | 1       | 1111         | "Incorrect MPIN entered" |
      | 2       | 2222         | "Incorrect MPIN entered" |
      | 3       | 3333         | "Incorrect MPIN entered" |
      | 4       | 4444         | "MPIN Retry maxed out"   |

  Scenario Outline: Login attempt with invalid OTP
    Given the user has entered a registered mobile number
    When the user enters an "<invalid_otp>"
    Then the message "<popup_message>" is displayed
    And the user remains on the OTP verification screen

    Examples:
      | attempt | invalid_otp    | popup_message                    |
      | 1       | 123456         | "Let's try that again"           |
      | 2       | 123456         | "Let's try that again"           |
      | 3       | 000000         | "Retries have been exceeded."    |

  Scenario: Login requires device verification on a new device
    Given the user is logging in from a new or unrecognized device
    And the user enters a registered mobile number
    And the user enters a valid OTP
    And the user enters a valid MPIN
    Then the device verification screen is displayed
    And the user is prompted to verify the new device

