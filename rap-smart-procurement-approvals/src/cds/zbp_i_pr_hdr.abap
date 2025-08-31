CLASS zbp_i_pr_hdr DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    INTERFACES: if_abap_behv.
  PRIVATE SECTION.
    TYPES: BEGIN OF ty_item,
             itemuuid   TYPE sysuuid_x16,
             quantity   TYPE p LENGTH 16 DECIMALS 3,
             net_price  TYPE p LENGTH 16 DECIMALS 2,
             line_total TYPE p LENGTH 16 DECIMALS 2,
             pruuid     TYPE sysuuid_x16,
           END OF ty_item.
ENDCLASS.

CLASS zbp_i_pr_hdr IMPLEMENTATION.

ENDCLASS.