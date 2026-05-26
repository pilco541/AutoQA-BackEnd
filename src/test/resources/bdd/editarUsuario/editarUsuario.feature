@editarUsuario
Feature: Permite editar usuarios

  Como un administrador del sistema,
  Quiero poder editar los usuarios a través de la API,
  Para administrar la base de datos de usuarios

  Background:
    * configure ssl = true
    * url 'https://serverest.dev/usuarios'
    * def editarParams = read('classpath:data/editarUsuario/editarParams.json')
    * def editarBody = read('classpath:data/editarUsuario/editarBody.json')
    * def schema = read('classpath:schema/editarUsuario/editarSchema.json')

  Scenario: Editar usuario existente en la base de datos
    * def id = editarParams.usuarioExistente._id
    Given path id
    And request editarBody.editarDatosValidos
    When method put
    Then status 200
    And match response == schema.usuarioEditado
    And match response.message contains 'Registro alterado com sucesso'

  Scenario: Editar usuario No existente en la base de datos
    * def id = editarParams.usuarioNoExistente._id
    Given path id
    And request editarBody.editarIdNoRegistrado
    When method put
    Then status 201
    And match response == schema.usuarioRegistrado
    And match response.message contains 'Cadastro realizado com sucesso'
    #Eliminar usuario registrado
    * def idUsuarioNuevo = response._id
    * path idUsuarioNuevo
    * method delete
    * status 200
    * match response.message contains 'Registro excluído com sucesso'

  Scenario: Editar usuario con correo existente
    * def id = editarParams.usuarioNoExistente._id
    Given path id
    And request editarBody.editarCorreoExistente
    When method put
    Then status 400
    And match response.message contains 'Este email já está sendo usado'