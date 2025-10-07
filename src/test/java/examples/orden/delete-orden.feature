@Test
Feature: Eliminar orden
  @eliminar
  Scenario: Eliminar orden
    Given path 'store/order/'+idOrden
    And header Content-Type = 'application/json'
    And header User-agent = 'PostmanRuntime/7.47.1'
    When method delete
    Then status 200
    And print response
    And match response.code == 200

Feature: Consultar orden eliminada
  @consultarOrdeneliminada
  Scenario: Consultar orden
    Given path 'store/order/'+idOrden
    And header Content-Type = 'application/json'
    And header User-agent = 'PostmanRuntime/7.47.1'
    When method get
    Then status 200
    And print response

  @verificar
    Scenario: Verificar que la orden fue eliminada
        Given path 'store/order/'+idOrden
        And header Content-Type = 'application/json'
        And header User-agent = 'PostmanRuntime/7.47.1'
        When method get
        Then status 404
        And print response
        And match response.message == 'Orden no encontrada'
