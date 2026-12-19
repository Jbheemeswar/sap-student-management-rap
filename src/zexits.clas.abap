CLASS zexits DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zexits IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
SELECT *
from ZCALCULATE as s
INNER join zstu_city as c
ON s~student_id = c~student_id


 into table @DATA(lt_stud).
 if sy-subrc = 0.
 out->write( lt_stud ).
 ENDIF.

 ENDMETHOD.
ENDCLASS.
