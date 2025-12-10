CLASS zcl_cat_bd_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb .
    INTERFACES if_oo_adt_classrun.
    class-METHODS basic_amdp AMDP OPTIONS CLIENT INDEPENDENT READ-ONLY
                             IMPORTING VALUE(x) TYPE i
                                       VALUE(y) TYPE i
                             EXPORTING VALUE(res) TYPE i.
    class-METHODS get_airport AMDP OPTIONS CDS SESSION CLIENT DEPENDENT READ-ONLY
                             IMPORTING VALUE(code) TYPE /dmo/airport_id
                             EXPORTING VALUE(res) TYPE /dmo/airport_name.
       class-METHODS get_product_mrp AMDP OPTIONS CDS SESSION CLIENT DEPENDENT READ-ONLY
                             IMPORTING VALUE(i_tax) TYPE i
                             EXPORTING VALUE(otab) TYPE ZCAT_BD_TT_MRP.
      class-METHODS get_total_sales for TABLE FUNCTION ZCAT_BD_TF_SALES.
      CLASS-METHODS execute for scalar function ZCAT_BD_SF.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_CAT_BD_AMDP IMPLEMENTATION.


  METHOD basic_amdp BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT.
    --sql script code
    res := :x + :y;
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
*    "Calling my forst AMDP
*    zcl_cat_bd_amdp=>basic_amdp(
*      EXPORTING
*        x   = 20
*        y   = 60
*      IMPORTING
*        res = DATA(res)
*    ).

*    zcl_cat_bd_amdp=>get_airport(
*      EXPORTING
*        code = 'HAM'
*      IMPORTING
*        res  = data(res)
*    ).
*
*    out->write(
*      EXPORTING
*        data   = res
**        name   =
**      RECEIVING
**        output =
*    ).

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


  METHOD get_airport BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT USING /dmo/airport.

    SELECT name INTO res FROM "/DMO/AIRPORT" where airport_id = :code;

  ENDMETHOD.


  METHOD get_product_mrp BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
                         USING zbh_bd_pct.

   --declare variables
   declare lv_count integer;
   declare i integer;
   declare lv_mrp bigint;
   declare lv_price_d integer;
   --get all products in a implicit table
   lt_prod = select * from zbh_bd_pct;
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
        :otab.insert( (
                           :lt_prod.product_id[i],
                           :lt_prod.name[i],
                           :lt_prod.category[i],
                           :lt_prod.price[i],
                           :lv_price_d,
                           :lv_mrp
                       ) , i );
   END FOR ;

  ENDMETHOD.


  METHOD get_total_sales BY DATABASE function FOR HDB LANGUAGE SQLSCRIPT
         USING zbh_bd_bp zbh_bd_sh.

   return select bpa.client,
          bpa.company_name,
          sum( so.gross_amount ) as total_sales,
          so.currency_code as currency_code,
          rank(  ) over ( order by sum( so.gross_amount ) desc )  as customer_rank
           from zbh_bd_bp as bpa
           inner join zbh_bd_sh as so
           on bpa.bp_id = so.buyer
           group by bpa.client,
                    bpa.company_name, so.currency_code;

  ENDMETHOD.


  METHOD execute by DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT OPTIONS READ-ONLY.
    result = portion / total * 100;
  ENDMETHOD.
ENDCLASS.
