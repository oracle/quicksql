-- create tables

create table documents (
    id                                         number default on null to_number(sys_guid(), 'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX')
                                               constraint documents_id_pk primary key,
    title                                      varchar2(200 char),
    body                                       clob,
    embedding                                  vector(*,*,*),
    embedding_1536                             vector(1536),
    embedding_float32                          vector(1536,float32),
    embedding_float64                          vector(1536,float64),
    embedding_int8                              vector(768,int8),
    embedding_binary                           vector(*,binary),
    embedding_wildcard                         vector(*,float32),
    embedding_dense                             vector(1536,float32,dense),
    embedding_sparse                           vector(1536,float32,sparse),
    legacy_embedding                           vector(10240,*,*)
);



