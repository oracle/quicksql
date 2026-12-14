-- create tables

create table my_table (
    id        number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
              constraint my_table_id_pk primary key,
    org_no    varchar2(11 char),
    vat_nr    varchar2(20 char)
);

comment on column my_table.org_no is 'Swedish organization number XXXXXX-XXXX.';
comment on column my_table.vat_nr is 'VAT number for non swedish companies.';


