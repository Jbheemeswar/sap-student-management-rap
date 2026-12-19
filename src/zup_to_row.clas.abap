CLASS zup_to_row DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zup_to_row IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
SELECT student_id,
student_name
from ZCALCULATE
ORDER BY student_id
into table @DATA(lt_stud)
UP TO 5 ROWS.
out->write( lt_stud ).
ENDMETHOD.
ENDCLASS.
