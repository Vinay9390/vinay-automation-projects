Feature: feature file for templates

  Background:

    @createOrderAndGetOrder
    Scenario: create order and get the order
      * def createOrderPayload = createOrderPayload
      # create order
      * def createOder = call read('file:src/test/java/StoreTest/CommonAPI.feature@orderItem') {'RequestBody':#(createOrderPayload)}
      * karate.log("create response",createOder.response)
      * def OrderStoreID = createOder.response.id

      # get order from store
      * def getOrder = call read('file:src/test/java/StoreTest/CommonAPI.feature@getOrder') {'orderID':#(OrderStoreID)}
      * karate.log("get response",getOrder.response)

      #validation
      * match getOrder.response.id == OrderStoreID





