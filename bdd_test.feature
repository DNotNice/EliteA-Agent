Feature: API Testing

  Scenario: Root endpoint check
    Given the API server is running
    When a GET request is sent to the root endpoint
    Then the response status should be 200

  Scenario: Health check endpoint
    Given the API server is running
    When a GET request is sent to the /hello endpoint
    Then the response status should be 200

  Scenario: Register new user with valid credentials
    Given the API server is running
    When a POST request is sent to the /register endpoint with valid credentials
      | username  | password |
      | testuser  | pass123  |
    Then the response status should be 201

  Scenario: Register user with short username
    Given the API server is running
    When a POST request is sent to the /register endpoint with invalid credentials
      | username | password |
      | ab       | pass123  |
    Then the response status should be 400