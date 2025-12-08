CLASS zcl_bsh_sasg_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
interfaces if_oo_adt_classrun.
    INTERFACES if_amdp_marker_hdb .
    class-methods basic_ampd AMDP OPTIONS client INDEPENDENT READ-ONLY
    importing value(x) TYPE i
              value(y) TYPE i
              EXPORTING
                    VALUE(res) type i.

   class-methods get_airport AMDP OPTIONS cds SESSION CLIENT DEPENDENT READ-ONLY
                                    importing VALUE(code) TYPE /dmo/airport_id
                                    exporting value(res) TYPE /dmo/airport_name.

  class-methods get_product_mrp AMDP OPTIONS cds SESSION CLIENT DEPENDENT READ-ONLY
                                    importing VALUE(i_tax) TYPE i
                                    exporting value(otab) TYPE zbsh_sasg_tt_mrp.
  class-methods get_total_sales for table FUNCTION zbsh_sasg_tf_sales.
  class-methods execute for SCALAR FUNCTION ZBSH_SASG_SF.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_BSH_SASG_AMDP IMPLEMENTATION.


  METHOD basic_ampd by DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT.
    res:= :x + :y ;
  ENDMETHOD.


  method get_airport BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
  USING /dmo/airport.
  select name into res from "/DMO/AIRPORT" where airport_id = :code;
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
*    zcl_bsh_sasg_amdp=>get_airport(
*    EXPORTING
*        code = 'JFK'
*        IMPORTING
*        res = data(res)
*    ).
*    out->write(
*    EXPORTING data = res ).
  zcl_bsh_ab_amdp=>get_product_mrp(
     EXPORTING
       i_tax = 18
     IMPORTING
       otab  = data(itab)
   ).
   out->write(
     EXPORTING
       data   = itab
*        name   =
*      RECEIVING
*        output =
   ).
  ENDMETHOD.


  METHOD get_product_mrp by DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
   using zbsh_sasg_prod.
 declare lv_count integer;
 declare i integer;
 declare lv_mrp bigint;
 declare lv_price_d integer;
    --get all products in a implicit table
   lt_prod = select * from zbsh_sasg_prod;
    --count the records
   lv_count := record_count( :lt_prod );
   --Loop at each record, calculate the discounted price and add tax amount
   for i in 1..:lv_count do
   --calculate the dicounted price
   lv_price_d := :lt_prod.price[i] * ( 100 - :lt_prod.discount[i] ) / 100;
       lv_mrp := lv_price_d * ( 100 + :i_tax ) / 100 ;
       --if the MRP is over 3200 an extra 2%
   if lv_mrp > 3200 then
           lv_mrp := :lv_mrp * 0.98;
       END if;
       --fill the result table append wa to ktab

   :otab.insert(  (
   :lt_prod.product_id[i],
     :lt_prod.name[i],
     :lt_prod.category[i],
     :lt_prod.price[i],
     :lv_price_d,
      :lv_mrp

   ), i );

 END FOR;


  ENDMETHOD.


  METHOD get_total_sales by DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT
  using zbsh_sasg_bpa zbsh_sasg_so_hdr.
RETURN select bpa.client,
bpa.company_name,
sum(  so.gross_amount ) as total_sales,
so.currency_code as currency_code,
rank(  ) over ( order by sum( so.gross_amount ) desc ) as customer_rank
from zbsh_sasg_bpa as bpa inner join zbsh_sasg_so_hdr as so
on bpa.bp_id = so.buyer
           group by bpa.client,
                    bpa.company_name, so.currency_code;

  ENDMETHOD.


  METHOD EXECUTE by DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY.

  result = portion / total * 100;

  ENDMETHOD.
ENDCLASS.
