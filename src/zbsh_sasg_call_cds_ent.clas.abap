CLASS zbsh_sasg_call_cds_ent DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZBSH_SASG_CALL_CDS_ENT IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.
   select * from zbsh_sasg_cds_ent( p_ctry = 'IN' ) into table @data(itab).
   out->write(
     EXPORTING
       data   = itab
*        name   =
*      RECEIVING
*        output =
   ).
ENDMETHOD.
ENDCLASS.
