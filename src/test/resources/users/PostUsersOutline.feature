Feature: Registrar usuarios con diferentes datos

  Background:
    * url 'https://serverest.dev/'

  Scenario Outline: Registrar un usuario con datos variables
    * def user =
      """
      {
        "nome": "<nome>",
        "email": "<email>",
        "password": "<password>",
        "administrador": "<administrador>"
      }
      """

    Given path 'usuarios'
    And request user
    When method post
    Then status 201
    And print response

    Examples:
      | nome    | email               | password | administrador |
      | Ana     | ana@test.com        | 123456   | true          |
      | Bruno   | bruno@test.com      | abcdef   | false         |
      | Carla   | carla@test.com      | senha    | true          |