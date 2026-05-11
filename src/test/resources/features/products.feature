Feature: Consulta de productos API DummyJSON
  Como QA Automation Engineer
  Quiero validar consultas de productos
  Para confirmar contrato, códigos HTTP y estructura mínima de respuesta

  Background:
    * url baseUrl

  @api @products @positive
  Scenario Outline: Consultar producto existente por identificador <caseId>
    Given path 'products', <productId>
    When method get
    Then status <expectedStatus>
    And match response contains { id: <productId>, title: '#string', price: '#number' }

    Examples:
      | read('classpath:data/products.csv') |

  @api @products @negative
  Scenario: Consultar producto inexistente
    Given path 'products', 999999
    When method get
    Then status 404
    And match response.message contains 'not found'

  @api @contract
  Scenario: Buscar productos por texto
    Given path 'products', 'search'
    And param q = 'phone'
    When method get
    Then status 200
    And match response.products == '#[]'
    And match each response.products contains { id: '#number', title: '#string', price: '#number' }
