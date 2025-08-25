Feature: Editar usuarios con diferentes datos

  Background:
    * url 'https://serverest.dev/'

  Scenario Outline: Editar un usuario con datos variables
    * def user =
      """
      {
        "nome": "<nome>",
        "email": "<email>",
        "password": "<password>",
        "administrador": "<administrador>"
      }
      """

    Given path 'usuarios', '<id>'
    And request user
    When method put
    Then status 200
    And print response

    Examples:
      | id               | nome     | email            | password | administrador |
      | 0bLVnvKNJTaFA2Mo | prueba 2 | anadddd@edit.com | 654321   | true          |
      | 0kdlSI2yyax21BVC | prueba 3 | brunddo@edit.com | fedcba   | false         |
      | 0l9HOw4H0defwudx | prueba 4 | carla@edit.com   | ahnes    | true          |