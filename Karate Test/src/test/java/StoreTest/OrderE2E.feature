Feature: E2E files

  Background:

    * def CreateRequestBody = read('file:src/test/java/StoreTest/OrderItem.json')
  Scenario Outline:create order with different status

    * karate.log("before update",CreateRequestBody)
    * set CreateRequestBody.status = '<UpdatedStatus>'
    * set CreateRequestBody.petId = <newPetID>
    * karate.log("After updated",CreateRequestBody)
    * def commonOrderCreation = call read('file:src/test/java/StoreTest/OrderTemplate.feature@createOrderAndGetOrder') {'createOrderPayload':#(CreateRequestBody)}

    Examples:
    | UpdatedStatus | newPetID |
    |  approved     |  23      |
    |  delivered    |  21      |
    |  placed       |  27       |

 @createOrderWithDiffStatus
  Scenario:create order with delivered

    * karate.log("before update",CreateRequestBody)
    * set CreateRequestBody.status = "delivered"
    * karate.log("After updated",CreateRequestBody)
    * def commonOrderCreation = call read('file:src/test/java/StoreTest/OrderTemplate.feature@createOrderAndGetOrder') {'createOrderPayload':#(CreateRequestBody)}







