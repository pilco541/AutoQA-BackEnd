@eliminarUsuario
Feature: Permite eliminar usuarios

  Como un administrador del sistema,
  Quiero poder eliminar los usuarios a través de la API,
  Para administrar la base de datos de usuarios

  Background:
    * configure ssl = true
    * url 'https://serverest.dev/usuarios'
    * def usuario = read('classpath:data/eliminarUsuario/EUBody.json')
    * def datagenerada = read('classpath:data/eliminarUsuario/EUParams.json')
    * def schema = read('classpath:schema/eliminarUsuario/EUSchema.json')
    * def generarId16 = Java.type('helpers.eliminarUsuario.DataGenerator').generarId16

  Scenario: Eliminar usuario existente
    #Crear usuario nuevo momentaneo
    * request usuario.usuarioNuevo
    * method post
    * def idUsuarioNuevo = response._id
    #Eliminar usuario momentaneo
    Given path idUsuarioNuevo
    * print 'id : ' , idUsuarioNuevo
    When method delete
    * print 'response : ' , response
    Then status 200
    And match response == schema
    And match response.message contains 'Registro excluído com sucesso'

  Scenario: Eliminar usuario no existente
    * def id = generarId16()
    Given path id
    * print 'id : ' , id
    When method delete
    * print 'response : ' , response
    Then status 200
    And match response == schema
    And match response.message contains 'Nenhum registro excluído'