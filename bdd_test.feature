Feature: API Endpoint Testing
  As an API user
  I want to ensure all API endpoints function correctly
  So that the application works as expected

  Background:
    Given the API server is running at "http://localhost:4040"

  Scenario: Root Endpoint Check
    When I send a GET request to "/"
    Then the response status code should be 200
    And the response should contain valid data

  Scenario: Health Check
    When I send a GET request to "/hello"
    Then the response status code should be 200
    And the response should indicate the service is healthy

  Scenario: Register Valid User
    Given I have the following user details:
      | username | testuser |
      | password | pass123  |
    When I send a POST request to "/register" with the user details
    Then the response status code should be 201
    And the response should indicate successful registration
    And the user should be stored in the database

  Scenario: Register with Missing Username
    Given I have the following incomplete user details:
      | password | pass123 |
    When I send a POST request to "/register" with the incomplete details
    Then the response status code should be 400
    And the response should contain an error message about missing username

  Scenario: Register with Missing Password
    Given I have the following incomplete user details:
      | username | testuser |
    When I send a POST request to "/register" with the incomplete details
    Then the response status code should be 400
    And the response should contain an error message about missing password

  Scenario: Register with Short Username
    Given I have the following invalid user details:
      | username | ab      |
      | password | pass123 |
    When I send a POST request to "/register" with the invalid details
    Then the response status code should be 400
    And the response should contain an error message about username length

  Scenario: Register with Short Password
    Given I have the following invalid user details:
      | username | testuser |
      | password | p12      |
    When I send a POST request to "/register" with the invalid details
    Then the response status code should be 400
    And the response should contain an error message about password length
