Feature: Number Range


Scenario: Szám a tartományon belül
    Given the Number 50
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "True"

Scenario: Szám a tartomány alatt
    Given the Number -5
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "False" 

Scenario: Szám a tartomány felett
    Given the Number 150
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "False"

Scenario: Szám a minimum határon
    Given the number 0
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "True"

Scenario: Szám a maximum határon
    Given the Number 100
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "True"

Scenario: Szám tört Szám
    Given the Number 3.4
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "True"

Scenario: Minuszos tartomány
    Given the Number -33
    And minimum is 0
    And maximum is 100 
    When I check the number
    Then the result should be "False"

    