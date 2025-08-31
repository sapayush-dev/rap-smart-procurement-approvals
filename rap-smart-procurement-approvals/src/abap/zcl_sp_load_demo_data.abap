CLASS zcl_sp_load_demo_data DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_sp_load_demo_data IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    out->write( |Loading demo PR data...| ).
    " TODO: Insert demo rows into PR header/item tables via RAP saver or EML once DDIC is active
    out->write( |Done.| ).
  ENDMETHOD.
ENDCLASS.