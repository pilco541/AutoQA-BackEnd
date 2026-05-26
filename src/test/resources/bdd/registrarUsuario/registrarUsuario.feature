@registrarUsuario
Feature: Permite registrar usuarios

  Como un administrador del sistema,
  Quiero poder registrar los usuarios a través de la API,
  Para administrar la base de datos de usuarios

  Background:
    * configure ssl = true
    * url 'https://serverest.dev/usuarios'
    * def data = read('classpath:data/registrarUsuario/RUBody.json')
    * def schema = read('classpath:schema/registrarUsuario/RUSchemasSucces.json')

  Scenario: Registrar usuario nuevo con datos válidos
    Given request data.registroDatosValidos[0]
    * print 'body : ' , data.registroDatosValidos[0]
    When method post
    Then status 201
    And match response == schema
    * def idUsuarioNuevo = response._id
    #Eliminar usuario registrado
    * path idUsuarioNuevo
    * method delete
    * status 200
    * match response.message contains 'Registro excluído com sucesso'

  Scenario: Registrar fallido usuario con correo ya utilizado
    Given request data.registroDatosInvalidos[0]
    * print 'body : ' , data.registroDatosInvalidos[0]
    When method post
    Then status 400
    And match response.message contains 'Este email já está sendo usado'
