CLASS zcl_sp_auth DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    CLASS-METHODS check_is_approver
      IMPORTING i_user TYPE syuname
      RETURNING VALUE(rv_ok) TYPE abap_bool.
ENDCLASS.

CLASS zcl_sp_auth IMPLEMENTATION.
  METHOD check_is_approver.
    " TODO: Replace with real auth check (IAM role / table)
    rv_ok = xsdbool( i_user CP 'A*' ).
  ENDMETHOD.
ENDCLASS.