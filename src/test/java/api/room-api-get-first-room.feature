Feature: Room API helper

  Background:
    * def apiBaseUrl = karate.get('apiBaseUrl')

  Scenario: Get first room from API
    Given url apiBaseUrl
    And path 'room'
    When method get
    Then status 200

    * print 'API response:', response

    * def firstRoom   = response.rooms[0]
    * def roomName    = firstRoom.roomName
    * def roomPrice   = firstRoom.roomPrice
    * def description = firstRoom.description

    * print 'API room name        :', roomName
    * print 'API room price       :', roomPrice
    * print 'API room description :', description
