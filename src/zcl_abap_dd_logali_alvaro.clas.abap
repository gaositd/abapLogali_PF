CLASS zcl_abap_dd_logali_alvaro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    TYPES:BEGIN OF ty_employee,
            employee_id TYPE c LENGTH 10,
            first_name  TYPE zde_firstname_logali,
            last_name   TYPE zde_last_name_logali,
            start_date  TYPE zde_start_date_logali,
            cathegory   TYPE zde_job_cathegory_logali.
            INCLUDE TYPE zst_employee_address_logali.
    TYPES:END OF ty_employee.
    TYPES:BEGIN OF ty_employee_nested,
            employee_id TYPE c LENGTH 10,
            first_name  TYPE zde_firstname_logali,
            last_name   TYPE zde_last_name_logali,
            start_date  TYPE zde_start_date_logali,
            cathegory   TYPE zde_job_cathegory_logali,
            addres TYPE zst_employee_address_logali,
          END OF ty_employee_nested.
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

    DATA:ti_employees        TYPE STANDARD TABLE OF ty_employee,
         ti_employees_nested TYPE STANDARD TABLE OF ty_employee_nested.

    DATA: ti_address_employee_table_type TYPE ztt_employee_address_logali.

    DATA: wa_employee         TYPE zst_employees_include_logali,
          wa_employee2        TYPE zst_employees_include2_logali,
          wa_employee3        TYPE zst_employees_include3_logali,
          wa_employee4        TYPE ty_employee,
          wa_employee_nested  TYPE ty_employee_nested,
          wa_address_employee_table_type TYPE ZST_EMPLOYEE_ADDRESS_LOGALI.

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

    wa_employee3-address_id = '004'.
    wa_employee3-address-address_id = '003'.

    wa_employee4-employee_id    = '006'.
    wa_employee4-first_name     = 'Alvaro'.
    wa_employee4-last_name      = 'Gamez Chavez'.
    wa_employee4-cathegory      = '03'.
    wa_employee4-start_date     = cl_abap_context_info=>get_system_date( ).
    wa_employee4-address_id     = '003'.
    wa_employee4-country_code   = 'MXN'.
    wa_employee4-city           = 'Durango'.
    wa_employee4-region         = 'Durango'.
    wa_employee4-zip_code       = 34190.
    wa_employee4-street_name    = 'Hilario Moreno'.
    wa_employee4-streen_number  = 311.
    wa_employee4-appartment     = 'N/A'.

    wa_employee_nested-employee_id           = '007'.
    wa_employee_nested-first_name            = 'Mauricio'.
    wa_employee_nested-last_name             = 'Gamez Chavez'.
    wa_employee_nested-cathegory             = '04'.
    wa_employee_nested-start_date            = cl_abap_context_info=>get_system_date( ).
    wa_employee_nested-addres-address_id     = '005'.
    wa_employee_nested-addres-country_code   = 'MXN'.
    wa_employee_nested-addres-city           = 'Durango'.
    wa_employee_nested-addres-region         = 'Durango'.
    wa_employee_nested-addres-zip_code       = 34000.
    wa_employee_nested-addres-street_name    = 'Hidalgo'.
    wa_employee_nested-addres-streen_number  = '340 norte'.
    wa_employee_nested-addres-appartment     = 'N/A'.

    wa_address_employee_table_type-address_id = '008'.
    APPEND wa_address_employee_table_type TO ti_address_employee_table_type.

    out->write( |{ lv_first_name } { lv_last_name } { lv_job_cathegory } { lv_addressid } { lv_job_cathegory } { lv_start_date }| ).
    out->write( data = wa_employee name = 'wa_employee' ).
    out->write( data = wa_employee2 name = 'wa_employee2' ).
    out->write( wa_employee3-address-address_id ).
    out->write( wa_employee3-address_id ).
    out->write( data = wa_employee4 name = 'wa_employee4' ).
    out->write( data = wa_employee_nested name = 'wa_employee_nested' ).
    out->write( ti_address_employee_table_type ).
  ENDMETHOD.

ENDCLASS.
