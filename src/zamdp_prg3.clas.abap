CLASS zamdp_prg3 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
  INTERFACES if_amdp_marker_hdb.
  INTERFACES if_oo_adt_classrun.
  TYPES: BEGIN OF ty_stud,
  student_id TYPE zcalculate-student_id,
  student_name TYPE zcalculate-student_name,
  end of ty_stud,
  tt_stud TYPE STANDARD TABLE OF ty_stud WITH EMPTY KEY.
  METHODS get_students
  AMDP OPTIONS READ-ONLY CDS SESSION CLIENT DEPENDENT
  EXPORTING VALUE(pout) TYPE tt_stud.

ENDCLASS.

CLASS zamdp_prg3 IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
get_students( importing pout = DATA(lt_stud) ) .
out->write( lt_stud ).
ENDMETHOD.

METHOD get_students
BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
OPTIONS READ-ONLY USING zcalculate.
pout = select student_id, student_name
from zcalculate
where client =  SESSION_CONTEXT( 'CLIENT' );

endmethod.
ENDCLASS.
