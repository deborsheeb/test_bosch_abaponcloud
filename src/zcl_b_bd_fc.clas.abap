CLASS zcl_b_bd_fc DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.



CLASS ZCL_B_BD_FC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  SELECT * FROM ZBH_BD_CDS_ENTITY( p_ctry = 'IN' ) into table @data(itab).

    out->write( data = itab
*                name =
*      RECEIVING
*                output =
    ).
  ENDMETHOD.
ENDCLASS.
