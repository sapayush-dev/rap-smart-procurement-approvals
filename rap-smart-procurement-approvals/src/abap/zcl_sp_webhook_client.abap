CLASS zcl_sp_webhook_client DEFINITION PUBLIC FINAL.
  PUBLIC SECTION.
    CONSTANTS c_dest TYPE string VALUE 'WEBHOOK_SP'. "Change to your destination name
    CLASS-METHODS post_approval_event
      IMPORTING i_pr_uuid   TYPE sysuuid_x16
                i_status    TYPE string
                i_payload   TYPE string OPTIONAL.
  PRIVATE SECTION.
    CLASS-METHODS get_client RETURNING VALUE(ro_client) TYPE REF TO if_web_http_client.
ENDCLASS.

CLASS zcl_sp_webhook_client IMPLEMENTATION.
  METHOD get_client.
    ro_client = cl_web_http_client_manager=>create_by_http_destination( i_destination = c_dest ).
  ENDMETHOD.

  METHOD post_approval_event.
    DATA(lo_client) = get_client( ).
    DATA(lo_request) = lo_client->get_http_request( ).
    lo_request->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).

    DATA(lv_json) = |{{ "pr_uuid": "{ i_pr_uuid }", "status": "{ i_status }" }}|.
    IF i_payload IS NOT INITIAL.
      lv_json = i_payload.
    ENDIF.

    lo_request->set_text( lv_json ).
    DATA(lo_response) = lo_client->execute( if_web_http_client=>post ).
    IF lo_response->get_status( ) >= 400.
      DATA(lv_body) = lo_response->get_text( ).
      RAISE EXCEPTION NEW cx_static_check( TEXTID = cx_static_check=>others ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.