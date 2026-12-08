-- create tables

create table "顧客" (
    id    number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
          constraint "顧客_id_pk" primary key
);


create table "注文" (
    id         number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
               constraint "注文_id_pk" primary key,
    "顧客_id"    number               constraint "注文_顧客_id_fk"
               references "顧客",
    item       varchar2(100 char)
);

-- table index
create index "注文_i1" on "注文" ("顧客_id");



