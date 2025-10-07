Feature: Crear una orden PetStore
  @crearOrden
  Scenario: Crear orden
    Given url 'https://petstore.swagger.io/v2/store/order'
    And header Content-Type = 'application/json'
    And header User-agent = 'PostmanRuntime/7.47.1'
    And request
    """
    {
      "id": 4,
      "petId": 9,
      "quantity": 1,
      "shipDate": "2024-06-12T14:20:16.123Z",
      "status": "placed",
      "complete": true
    }
    """
    When method post
    Then status 200
    And print response
    * def idOrden = response.id