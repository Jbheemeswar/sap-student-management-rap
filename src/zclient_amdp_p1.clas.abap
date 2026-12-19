CLASS zclient_amdp_p1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  INTERFACES if_amdp_marker_hdb.
  TYPES: BEGIN OF ty_client,
         client_id TYPE ZCLIENTS-client_id,
         requirement TYPE zclients-requirement,
         loc TYPE ZCLIENTS-loc,
         end of ty_client,
  tt_client type STANDARD TABLE OF ty_client WITH EMPTY KEY.
  METHODS get_clients AMDP OPTIONS READ-ONLY CDS SESSION CLIENT DEPENDENT
  EXPORTING VALUE(POUT) TYPE tt_client.


ENDCLASS.



CLASS zclient_amdp_p1 IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
get_clients( importing pout = DATA(lt_client) ).
out->write( lt_client ).
ENDMETHOD.
METHOD get_clients BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY USING ZCLIENTS.
pout = select client_id,requirement, loc from zclients
where requirement = 'SAP' and client = session_context( 'CLIENT' );
ENDMETHOD.



ENDCLASS.
