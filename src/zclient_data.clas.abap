CLASS zclient_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.

ENDCLASS.

CLASS zclient_data IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
DATA lt_client TYPE STANDARD TABLE OF zclients.
lt_client = value #( (  client_id = '100' name = 'S_DEV' requirement = 'SAP' loc = 'CHEN' duration = '2months' )
( client_id = '200' name = 'F_DEV' requirement = 'FRONTEND' loc = 'HYD' duration = '4 months' )
( client_id = '300' name = 'B_DEV' requirement = 'BACKEND' loc = 'BENG' duration = '5 months' )
( client_id = '400' name = 'D_DEV' requirement = 'DATA ANALYSIS' loc = 'PUNE' duration = '6 months' ) ).
MODIFY zclients FROM table @lt_client.
IF sy-subrc = 0.
out->write( 'its inserted' ).
out->write( lt_client ).
else.
out->write( 'its not inserted' ).
ENDIF.
ENDMETHOD.
ENDCLASS.
