Feature: Modify an existing user
  # Define the feature name as "Modify an existing user"

  Background:
    # Define the background steps that will be executed before each scenario

    * url 'https://serverest.dev/'
    # Set the base URL for the API requests

  Scenario: modify an existing user
    # Define a scenario to modify an existing user

    * def updatedUser =
      """
      {
         "nome": "Simone prueba",
         "email": "richardedwadrds@example.com",
         "password": "123456",
         "administrador": "false",
      }
      """
      # Define the updated user object with the necessary details

    Given path 'usuarios/0UbTfCOg8PzGm3ix'
    # Set the path to 'usuarios/0UbTfCOg8PzGm3ix' to modify the user with ID 0UbTfCOg8PzGm3ix

    And request updatedUser
    # Set the request body to the updated user object

    When method put
    # Perform a PUT request

    Then status 200
    # Verify that the response status is 200

    And print response
    # Print the response