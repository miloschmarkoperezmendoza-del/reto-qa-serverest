Feature: Usuarios API - CRUD

  Background:
    * url baseUrl
    * def dataGenerator = call read('../helpers/dataGenerator.js')
    * def userRequest = dataGenerator.createUser()
    * def userSchema = read('../schemas/userSchema.json')

  Scenario: CP001 - Obtener lista de todos los usuarios
    Given path 'usuarios'
    When method GET
    Then status 200
    And match response.usuarios == '#array'
    And match response.quantidade == '#number'

  Scenario: CP002 - Registrar un nuevo usuario con datos válidos
    Given path 'usuarios'
    And request userRequest
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'

  Scenario: CP003 - Buscar un usuario específico por ID
    Given path 'usuarios'
    And request userRequest
    When method POST
    Then status 201
    * def userId = response._id

    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response == userSchema
    And match response.nome == userRequest.nome
    And match response.email == userRequest.email
    And match response.password == userRequest.password
    And match response.administrador == userRequest.administrador
    And match response._id == userId

  Scenario: CP004 - Actualizar la información de un usuario existente
    Given path 'usuarios'
    And request userRequest
    When method POST
    Then status 201
    * def userId = response._id
    * def updatedEmail = 'milosch.updated' + java.lang.System.currentTimeMillis() + '@test.com'
    * def updatedUser =
      """
      {
        "nome": "Milosch Marko Actualizado",
        "email": "#(updatedEmail)",
        "password": "654321",
        "administrador": "false"
      }
      """

    Given path 'usuarios', userId
    And request updatedUser
    When method PUT
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

    Given path 'usuarios', userId
    When method GET
    Then status 200
    And match response.nome == updatedUser.nome
    And match response.email == updatedUser.email
    And match response.password == updatedUser.password
    And match response.administrador == updatedUser.administrador

  Scenario: CP005 - Eliminar un usuario del sistema
    Given path 'usuarios'
    And request userRequest
    When method POST
    Then status 201
    * def userId = response._id

    Given path 'usuarios', userId
    When method DELETE
    Then status 200
    And match response.message == 'Registro excluído com sucesso'

    Given path 'usuarios', userId
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'