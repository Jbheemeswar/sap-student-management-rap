CLASS zamdp_p1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_amdp_marker_hdb.
    INTERFACES if_oo_adt_classrun.

    TYPES tt_stud TYPE STANDARD TABLE OF zcalculate
      WITH EMPTY KEY.

    METHODS get_students
      AMDP OPTIONS READ-ONLY CDS SESSION CLIENT DEPENDENT
      EXPORTING VALUE(pout) TYPE tt_stud.
ENDCLASS.


CLASS zamdp_p1 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    get_students( IMPORTING pout = DATA(lt_stud) ).
    out->write( lt_stud ).
  ENDMETHOD.

  METHOD get_students
    BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY
    USING zcalculate.

    pout = SELECT *
             FROM zcalculate
            WHERE client = SESSION_CONTEXT( 'CLIENT' );

  ENDMETHOD.

ENDCLASS.
