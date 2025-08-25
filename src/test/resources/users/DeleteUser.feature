Feature: Delete an existing user
  # Define the feature name as "Delete an existing user"

  Background:
    # Define the background steps that will be executed before each scenario

    * url 'https://serverest.dev/'
    # Set the base URL for the API requests

  Scenario: delete an existing user
    # Define a scenario to delete an existing user

    Given path 'usuarios/f9q0yrAqrKCqyIIh'
    # Set the path to 'usuarios/f9q0yrAqrKCqyIIh' to delete the user with ID f9q0yrAqrKCqyIIh

    When method delete
    # Perform a DELETE request

    Then status 200
    # Verify that the response status is 200
