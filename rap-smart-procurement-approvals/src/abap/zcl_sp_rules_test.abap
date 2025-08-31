CLASS zcl_sp_rules_test DEFINITION PUBLIC FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS: test_total_calc FOR TESTING.
ENDCLASS.

CLASS zcl_sp_rules_test IMPLEMENTATION.
  METHOD test_total_calc.
    DATA items TYPE STANDARD TABLE OF string WITH EMPTY KEY. "placeholder for item type
    " Assert example
    cl_abap_unit_assert=>assert_equals( act = 2  exp = 2  msg = 'Sanity' ).
  ENDMETHOD.
ENDCLASS.