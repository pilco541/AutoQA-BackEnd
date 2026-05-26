@listarUsuario
Feature: Permite listar usuarios

  Como un administrador del sistema,
  Quiero poder listar los usuarios a través de la API,
  Para administrar la base de datos de usuarios

  Background:
    * configure ssl = true
    * url 'https://serverest.dev/usuarios'
    * def schema = read('classpath:schema/listarUsuario/luSchema.json')

  Scenario: Listar todos los usuarios
    Given path ''
    When method get
    Then status 200
    And match response == schema
    #no se puede realizar validación de schema debido a que el valor por defecto es el siguiente:
#  {"quantidade":22,
#  "usuarios":[
#  {"nome":"Fulano da Silva",
#  "email":"fulano@qa.com",
#  "password":"teste",
#  "administrador":"true",
#  "_id":"0uxuPY0cbmQhpEz1"}
#
#    y los registros posteriores tienen esta sintaxis
#  {"nome":"User Control de calidad",
#  "email":"qa.test7445@gmail.com",
#  "contraseña":"123",
#  "administrador":"true",
#  "_id":"1EtTje6iUYTaTJVk"}
#
#    en el primer registro tiene el valor "password" mientras que en los posteriores "contraseña"
#
