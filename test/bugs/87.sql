-- create tables

create table table2 (
    id               number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
                     constraint table2_id_pk primary key,
    fk_after         number not null,
    nn_before        number not null,
    ref_after        number not null,
    nn_before_ref    number not null
);

-- table index
create index table2_i1 on table2 (fk_after);

create index table2_i2 on table2 (nn_before);

create index table2_i3 on table2 (ref_after);

create index table2_i4 on table2 (nn_before_ref);



create table table1 (
    id      number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
            constraint table1_id_pk primary key,
    name    varchar2(20 char)
);



alter table table2 add constraint table2_fk_after_fk foreign key (fk_after) references table1;

alter table table2 add constraint table2_nn_before_fk foreign key (nn_before) references table1;

alter table table2 add constraint table2_ref_after_fk foreign key (ref_after) references table1;

alter table table2 add constraint table2_nn_before_ref_fk foreign key (nn_before_ref) references table1;

