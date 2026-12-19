CLASS zdatabaseside_filter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zdatabaseside_filter IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
SELECT * from ZCALCULATE
WHERE student_course = 'CSE'
INTO table @DATA(lt_stud).

out->write( lt_stud ).
ENDMETHOD.
ENDCLASS.
