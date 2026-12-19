CLASS ZCL_INSERT_DATA_43A1 DEFINITION
PUBLIC
FINAL
CREATE PUBLIC.
PUBLIC SECTION.
INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS ZCL_INSERT_DATA_43A1 IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
DATA lt_stud TYPE STANDARD TABLE OF zcalculate.
lt_stud = value #(
( student_id = '1001' student_name = 'Bheem' student_course = 'CSE' student_marks = 90 )
( student_id = '1002' student_name = 'Bindu' student_course = 'CSE-AI' student_marks = 100 )
( student_id = '1003' student_name = 'ram' student_course = 'CSE-DS' student_marks = 89 )
( student_id = '1004' student_name = 'suresh' student_course = 'AIML' student_marks = 40 )
( student_id = '1005' student_name = 'sai' student_course = 'CS' student_marks = 68 )
( student_id = '1006' student_name = 'Durga' student_course = 'ECE' student_marks = 76 )
( student_id = '1007' student_name = 'kiran' student_course = 'MECH' student_marks = 60 )
( student_id = '1008' student_name = 'pavan' student_course = 'DS' student_marks = 89 )
 ).

MODIFY zcalculate from TABLE @lt_stud.
IF sy-subrc = 0.
out->write( |{ sy-dbcnt } student saved | ).
out->write( lt_stud ).
ELSE.
out->write( 'not saved'  ).
endif.
ENDMETHOD.
ENDCLASS.



