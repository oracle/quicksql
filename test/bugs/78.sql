-- create tables

create table issue78 (
    id      number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
            constraint issue78_id_pk primary key,
    name    varchar2(255 char)
);



-- load data

insert into issue78 (
    id,
    name
) values (
    1,
    'Landon Glover'
);
insert into issue78 (
    id,
    name
) values (
    2,
    'Jack Jackson'
);

commit;


