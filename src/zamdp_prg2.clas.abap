CLASS zamdp_prg2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_amdp_marker_hdb.
  interfaces if_oo_adt_classrun.
  TYPES tt_stud TYPE STANDARD TABLE OF ZCALCULATE WITH EMPTY KEY.
  METHODS get_students
  AMDP OPTIONS READ-ONLY cds session client dependent
  exporting value(pout) type tt_stud.

ENDCLASS.



CLASS zamdp_prg2 IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
get_students( importing pout = DATA(lt_stud) ).
out->write( lt_stud ).
ENDMETHOD.
METHOD get_students BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
OPTIONS READ-ONLY USING zcalculate.
pout = select *
from zcalculate where student_course = 'CSE';
endmethod.
ENDCLASS.
