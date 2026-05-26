@buscarUsuario
Feature: Permite buscar usuarios

  Como un administrador del sistema,
  Quiero poder buscar los usuarios a través de la API,
  Para administrar la base de datos de usuarios

  Background:
    * configure ssl = true
    * url 'https://serverest.dev/usuarios'
    * def data = read('classpath:data/buscarUsuario/BUParams.json')
    * def schema = read('classpath:schema/buscarUsuario/BUSchema.json')

  Scenario: Buscar usuario existente en la base de datos
    * def id = data.usuarioExistente._id
    Given path id
    When method get
    Then status 200
    And match response == schema.usuarioEncontrado

  Scenario: Buscar usuario NO existente en la base de datos
    * def id = data.usuarioNoExistente._id
    Given path id
    When method get
    Then status 400
    And match response == schema.usuarioNoEncontrado
    And match response.message contains 'Usuário não encontrado'

  Scenario Outline: Buscar usuario con ID formato incorrecto ( <tipo> )
    * def id = data.usuarioInvalido[<indice>]._id
    Given path id
    When method get
    Then status 400
    And match response == schema.usuarioInvalido
    And match response.id contains 'id deve ter exatamente 16 caracteres alfanuméricos'
    Examples:
        | tipo                      | indice |
        | Menos de 16 caracteres    |0       |
        | Más de 16 caracteres      |1       |
        | Caracteres especiales     |2       |