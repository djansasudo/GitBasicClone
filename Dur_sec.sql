Prevede cas uvedeny cizi zmena
--------------------------------------------------------------------------------
-- Rozdíl časů v [s]
--------------------------------------------------------------------------------
select  ( sysdate - hire_date ) * 24 * 60 * 60 as dursec from hr.employees order by 1 desc;
--------------------------------------------------------------------------------
--##########################  D HH:MM:SS  ######################################
--------------------------------------------------------------------------------
-- Převod dursec -> d:hh:mm:ss
--------------------------------------------------------------------------------
declare 
    dursec number;
    dd number; hh number; mm number; ss number;
    zdss number; zhss number; zmss number; zsss number; 
begin
--    dursec:=91805; -- 1d 01:30:05 - 5405 1805 5
    dursec:=601478469; -- 6961d 13:21:09 - 48069 1269 9
    -- dny 
    select floor(dursec/24/60/60) into dd from dual;     -- počet dní
    select dursec - (dd * 24*60*60) into zhss from dual; -- zbylé hodiny v sekundách
    -- hodiny 
    select floor(zhss/60/60) into hh from dual;     -- počet hodin
    select zhss - (hh * 60*60) into zmss from dual; -- zbylé minuty v sekundách
    -- minuty 
    select floor(zmss/60) into mm from dual;    -- počet minut
    select zmss - (mm *60) into zsss from dual; -- zbylé sekundy
    -- sekundy
    select floor(zsss/1) into ss from dual;  -- počet sekund
    
    dbms_output.put_line(dd || 'd ' || lpad(hh, 2, 0) || ':' || lpad(mm, 2, 0) || ':' || lpad(ss, 2, 0) || ' - ' || zhss || ' ' || zmss || ' ' || zsss );
end;
--------------------------------------------------------------------------------
-- Převod dursec -> d hh:mm:ss ale bez pomocných proměnných (vzniklo dosazením za proměnné) 
--------------------------------------------------------------------------------
declare 
    dursec number;
begin
    dursec:=5405; -- 0d 01:30:05 - 5405 1805 5
--    dursec:=91805; -- 1d 01:30:05 - 5405 1805 5
--    dursec:=601478469; -- 6961d 13:21:09 - 48069 1269 9
    dbms_output.put_line(
        floor(dursec/24/60/60) 
        || 'd ' || lpad((floor((dursec - ((floor(dursec/24/60/60)) * 24*60*60))/60/60)), 2, 0) 
        || ':' || lpad((floor(((dursec - ((floor(dursec/24/60/60)) * 24*60*60)) - ((floor((dursec - ((floor(dursec/24/60/60)) * 24*60*60))/60/60)) * 60*60))/60)), 2, 0) 
        || ':' || lpad(floor((((dursec - ((floor(dursec/24/60/60)) * 24*60*60)) - ((floor(dursec - ((floor(dursec/24/60/60)) * 24*60*60)/60/60)) * 60*60)) - ((floor(((dursec - ((floor(dursec/24/60/60)) * 24*60*60)) - ((floor(dursec - ((floor(dursec/24/60/60)) * 24*60*60)/60/60)) * 60*60))/60)) *60))/1), 2, 0) 
        -- zbylé časy v sekundách
        || ' - ' || (dursec - ((floor(dursec/24/60/60)) * 24*60*60)) 
        || ' ' || ((dursec - ((floor(dursec/24/60/60)) * 24*60*60)) - ((floor((dursec - ((floor(dursec/24/60/60)) * 24*60*60))/60/60)) * 60*60)) 
        || ' ' || (((dursec - ((floor(dursec/24/60/60)) * 24*60*60)) - ((floor((dursec - ((floor(dursec/24/60/60)) * 24*60*60))/60/60)) * 60*60)) - (( floor(((dursec - ((floor(dursec/24/60/60)) * 24*60*60)) - ((floor((dursec - ((floor(dursec/24/60/60)) * 24*60*60))/60/60)) * 60*60))/60)) *60)) 
        );
end;
--------------------------------------------------------------------------------
--##########################  F_DURSEC_TO_DHHMMSS  #############################
--------------------------------------------------------------------------------
create or replace function F_DURSEC_TO_DHHMMSS ( dursec in number ) return varchar2 as
/******************************************************************************
/* Function:  Converts time in seconds into string format d hh:mm:ss
/* Input:     Duration time in seconds
/* Output:    Duration time in format d hh:mm:ss
/* Examples:  select F_DURSEC_TO_DHHMMSS (91805) as dif_time from dual; => 1d 01:30:05
/*            select F_DURSEC_TO_DHHMMSS ((sysdate - hire_date) * 24*60*60) as dif_time from hr.employees 
/* Revisions: 2020-02-05 | 1.0 | PKm .. initial version       
/******************************************************************************/
    dd number; hh number; mm number; ss number;
    zdss number; zhss number; zmss number; zsss number; 
BEGIN
    -- dny 
    select floor(dursec/24/60/60) into dd from dual;     -- počet dní
    select dursec - (dd * 24*60*60) into zhss from dual; -- zbylé hodiny v sekundách
    -- hodiny 
    select floor(zhss/60/60) into hh from dual;     -- počet hodin
    select zhss - (hh * 60*60) into zmss from dual; -- zbylé minuty v sekundách
    -- minuty 
    select floor(zmss/60) into mm from dual;    -- počet minut
    select zmss - (mm *60) into zsss from dual; -- zbylé sekundy
    -- sekundy
    select floor(zsss/1) into ss from dual;  -- počet sekund
    
    return dd || 'd ' || lpad(hh, 2, 0) || ':' || lpad(mm, 2, 0) || ':' || lpad(ss, 2, 0) ;
END F_DURSEC_TO_DHHMMSS;
-------------------------------------------------------------------------------- 
/******************************************************************************/
-------------------------------------------------------------------------------- 
-- drop function F_DURSEC_TO_DHHMMSS;
-------------------------------------------------------------------------------- 
-- example
select 
      to_char (e.hire_date, 'YYYY-MM-DD HH24:MI:SS') as hire_date
    , sysdate - e.hire_date as dif_in_days -- difference in days
    , (sysdate - e.hire_date) * 24*60*60 as dif_in_seconds -- difference in seconds
    , F_DURSEC_TO_DHHMMSS ((sysdate - e.hire_date) * 24*60*60) as dif_time 
  from hr.employees e
  order by 2 asc;
--------------------------------------------------------------------------------
--##########################  HH:MM:SS  ########################################
--------------------------------------------------------------------------------
-- Převod dursec -> hh:mm:ss
--------------------------------------------------------------------------------
declare 
    dursec number;
    hh number; mm number; ss number;
    zhss number; zmss number; zsss number; 
begin
    dursec:=91805; -- 25:30:05 - 1805 5
    -- hodiny 
    select floor(dursec/60/60) into hh from dual;     -- počet hodin
    select dursec - (hh * 60*60) into zmss from dual; -- zbylé minuty v sekundách
    -- minuty 
    select floor(zmss/60) into mm from dual;    -- počet minut
    select zmss - (mm *60) into zsss from dual; -- zbylé sekundy
    -- sekundy
    select floor(zsss/1) into ss from dual;  -- počet sekund
    
    dbms_output.put_line(hh || ':' || lpad(mm, 2, 0) || ':' || lpad(ss, 2, 0) || ' - ' || zmss || ' ' || zsss );
end;
--------------------------------------------------------------------------------
-- Převod dursec -> hh:mm:ss ale bez pomocných proměnných (vzniklo dosazením za proměnné) 
--------------------------------------------------------------------------------
declare 
    dursec number;
begin
    dursec:=91805; -- 25:30:05 - 1805 5
   
    dbms_output.put_line(
        floor(dursec/60/60) 
        || ':' || lpad(floor((dursec - ((floor(dursec/60/60)) * 60*60))/60), 2, 0) 
        || ':' || lpad(floor(((dursec - ((floor(dursec/60/60)) * 60*60)) - ((floor((dursec - ((floor(dursec/60/60)) * 60*60))/60)) *60))/1), 2, 0) 
        -- zbylé časy v sekundách
        || ' - ' || (dursec - ((floor(dursec/60/60)) * 60*60))
        || ' ' || ((dursec - ((floor(dursec/60/60)) * 60*60)) - ((floor((dursec - ((floor(dursec/60/60)) * 60*60))/60)) *60)) 
        );
end;
--------------------------------------------------------------------------------
--##########################  F_DURSEC_TO_HHMMSS  ##############################
--------------------------------------------------------------------------------
create or replace function F_DURSEC_TO_HHMMSS ( dursec in number ) return varchar2 as
/******************************************************************************
/* Function:  Converts time in seconds into string format hh:mm:ss
/* Input:     Duration time in seconds
/* Output:    Duration time in format hh:mm:ss
/* Examples:  select F_DURSEC_TO_HHMMSS (91805) as dif_time from dual; => 25:30:05
/*            select F_DURSEC_TO_HHMMSS ((sysdate - hire_date) * 24*60*60) as dif_time from hr.employees 
/* Revisions: 2020-02-05 | 1.0 | PKm - initial version       
/******************************************************************************/
    hh number; mm number; ss number;
    zhss number; zmss number; zsss number; 
BEGIN
    -- hodiny 
    select floor(dursec/60/60) into hh from dual;     -- počet hodin
    select dursec - (hh * 60*60) into zmss from dual; -- zbylé minuty v sekundách
    -- minuty 
    select floor(zmss/60) into mm from dual;    -- počet minut
    select zmss - (mm *60) into zsss from dual; -- zbylé sekundy
    -- sekundy
    select floor(zsss/1) into ss from dual;  -- počet sekund

  return hh || ':' || lpad(mm, 2, 0) || ':' || lpad(ss, 2, 0) ;
END F_DURSEC_TO_HHMMSS;
-------------------------------------------------------------------------------- 
/******************************************************************************/
-------------------------------------------------------------------------------- 
-- drop function F_DURSEC_TO_HHMMSS;
-------------------------------------------------------------------------------- 
-- example
select 
      to_char (e.hire_date, 'YYYY-MM-DD HH24:MI:SS') as hire_date
    , sysdate - e.hire_date as dif_in_days -- difference in days
    , (sysdate - e.hire_date) * 24*60*60 as dif_in_seconds -- difference in seconds
    , F_DURSEC_TO_HHMMSS ((sysdate - e.hire_date) * 24*60*60) as dif_time 
  from hr.employees e
  order by 2 asc;
-------------------------------------------------------------------------------- 
--##############################################################################
-------------------------------------------------------------------------------- 













