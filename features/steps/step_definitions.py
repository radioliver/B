from behave import given, when, then
from src.number_range import is_in_range

@given('the Number {number}')
def step_given_number(context, number):
    context.number = float(number)

@given('minimum is {min}')
def step_given_number(context, min):
    context.min = int(min)

@given('maximum is {max}')
def step_given_number(context, max):
    context.max = int(max)

@when('I check the number')
def step_when_check_number(context):
    context.result = is_in_range(context.number, context.min, context.max)

@then('the result should be "{result}"')
def step_then_result(context, result):
    assert context.result == bool(result), f'Expected {result}, but got {context.result}'
    
    