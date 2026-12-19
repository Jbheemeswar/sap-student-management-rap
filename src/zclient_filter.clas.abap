CLASS zclient_filter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zclient_filter IMPLEMENTATION.
method if_oo_adt_classrun~main.
SELECT client_id,
       name,
       requirement,
       loc,
       duration
       from zclients
       where requirement = 'SAP' and loc = 'CHEN'
       into @DATA(lt_client).
ENDSELECT.
if sy-subrc = 0.
out->write( 'its done' ).
out->write( lt_client ).
else.
out->write( 'its not done' ).
endif.
ENDMETHOD.

ENDCLASS.
