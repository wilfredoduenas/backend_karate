Feature: Registrar usuarios desde archivo JSON

  Background:
    * url 'https://serverest.dev/'
    * def users = read('data/users.json')

  Scenario Outline: Registrar usuario desde JSON
    * def user = users[<index>]
    Given path 'usuarios'
    And request user
    When method post
    Then status 201
    And print response

    Examples:
      | index |
      | 0     |
      | 1     |