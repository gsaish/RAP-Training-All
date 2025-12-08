CLASS zcl_bsh_sasg_1cl DEFINITION
PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_BSH_SASG_1CL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    out->write(
      EXPORTING
        data   = |Hello { sy-uname }, welcome to abap on cloud and RAP course|
*        name   =
*      RECEIVING
*        output =
    ).


  ENDMETHOD.
ENDCLASS.
