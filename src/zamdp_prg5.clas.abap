CLASS zamdp_prg5 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  INTERFACES if_amdp_marker_hdb.
  TYPES: BEGIN OF ty_count,
        total TYPE i,
        END OF ty_count,
        tt_stud TYPE STANDARD TABLE OF ty_count WITH EMPTY KEY.
  METHODS get_students AMDP OPTIONS READ-ONLY CDS SESSION CLIENT DEPENDENT
  EXPORTING VALUE(pout) TYPE tt_stud.

ENDCLASS.

CLASS zamdp_prg5 IMPLEMENTATION.
METHOD if_oo_adt_classrun~main.
get_students( IMPORTING pout = DATA(lt_stud) ).
out->write( lt_stud ).
ENDMETHOD.
METHOD get_students BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
OPTIONS READ-ONLY USING zcalculate.
pout = select COUNT(*) AS total
FROM zcalculate where client = SESSION_CONTEXT( 'CLIENT' );
ENDMETHOD.
ENDCLASS.
