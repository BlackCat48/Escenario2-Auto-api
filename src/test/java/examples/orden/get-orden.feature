Feature: Consultar Orden por id
  @consultarOrden
  Scenario: Consultar orden
    * call read('classpath:examples/orden/post-orden.feature@CrearOrden')
    Given url 'https://petstore.swagger.io/v2/store/order'+idOrden
    * def link = 'https://petstore.swagger.io/v2/store/order'+idOrden
    And print link
    And header Content-Type = 'application/json'
    And header User-agent = 'PostmanRuntime/7.47.1'
    When method get
    Then status 200
    And print response