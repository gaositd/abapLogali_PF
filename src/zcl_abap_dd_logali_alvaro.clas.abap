CLASS zcl_abap_dd_logali_alvaro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_abap_dd_logali_alvaro IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA: lv_first_name TYPE zde_firstname_logali,
          lv_last_name TYPE zde_last_name_logali,
          lv_job_cathegory TYPE zde_job_cathegory_logali,
          lv_start_date TYPE zde_start_date_logali,
          lv_addressID  TYPE zde_address_id.

    lv_first_name = 'Ayde Cristina'.
    lv_last_name = 'Gamez Meraz'.
    lv_job_cathegory = '0001'.
    lv_start_date = cl_abap_context_info=>get_system_date( ).
    lv_addressid = '00001'.

    out->write( |{ lv_first_name } { lv_last_name } { lv_job_cathegory } { lv_addressid } { lv_job_cathegory } { lv_start_date }| ).
  ENDMETHOD.

ENDCLASS.
