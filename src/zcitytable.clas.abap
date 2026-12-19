CLASS zcitytable DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcitytable IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
DATA lt_stud TYPE STANDARD TABLE OF ZSTU_CITY.
lt_stud = value #(
( student_id = '1001' location = 'Tanuku' )
( student_id = '1002' location = 'velpur' )
 ).
MODIFY ZSTU_CITY from TABLE @lt_stud.
if sy-subrc = 0.
out->write( 'inserted' ).
out->write( lt_stud ).
else.
out->write( 'Not inserted' ).
ENDIF.
ENDMETHOD.



ENDCLASS.
