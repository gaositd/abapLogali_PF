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
    DATA: lv_first_name    TYPE zde_firstname_logali,
          lv_last_name     TYPE zde_last_name_logali,
          lv_job_cathegory TYPE zde_job_cathegory_logali,
          lv_start_date    TYPE zde_start_date_logali,
          lv_addressID     TYPE zde_address_id.

    data: wa_employee TYPE zst_employees_include_logali,
          wa_employee2 TYPE zst_employees_include2_logali.

    lv_first_name     = 'Ayde Cristina'.
    lv_last_name      = 'Gamez Meraz'.
    lv_job_cathegory  = '0001'.
    lv_start_date     = cl_abap_context_info=>get_system_date( ).
    lv_addressid      = '00001'.

    wa_employee-employee_id = '0000000001'.
    wa_employee-first_name  = 'Daniela Iveth'.
    wa_employee-last_name   = 'Meraz Silva'.
    wa_employee-cathegory   = '02'.
    wa_employee-start_date  = cl_abap_context_info=>get_system_date( ).
    wa_employee-address_id  = '00001'.

    wa_employee2-employee_id            = '002'.
    wa_employee2-first_name             = 'Alvaro'.
    wa_employee2-last_name              = 'Gamez Chavez'.
    wa_employee2-cathegory              = '03'.
    wa_employee2-start_date             = cl_abap_context_info=>get_system_date( ).
    wa_employee2-address-address_id     = '003'.
    wa_employee2-address-country_code   = 'MXN'.
    wa_employee2-address-city           = 'Durango'.
    wa_employee2-address-region         = 'Durango'.
    wa_employee2-address-zip_code       = 34190.
    wa_employee2-address-street_name    = 'Hilario Moreno'.
    wa_employee2-address-streen_number  = 311.
    wa_employee2-address-appartment     = 'N/A'.

    out->write( |{ lv_first_name } { lv_last_name } { lv_job_cathegory } { lv_addressid } { lv_job_cathegory } { lv_start_date }| ).
    out->write( data = wa_employee name = 'wa_employee' ).
    out->write( data = wa_employee2 name = 'wa_employee2' ).
  ENDMETHOD.

ENDCLASS.
