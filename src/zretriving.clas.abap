CLASS zretriving DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zretriving IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
SELECT student_id,
student_name,
student_course,
student_marks
FROM zcalculate
WHERE CAST( student_marks AS FLTP ) > ( SELECT AVG( student_marks ) FROM zcalculate )
into table @DATA(lt_stud).
if sy-subrc = 0.
out->write( 'The records are inserted' ).
out->write( lt_stud ).
ELSE.
out->write( 'its not inserted' ).
endif.
ENDMETHOD.
ENDCLASS.



