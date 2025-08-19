CREATE TABLE branch_mstr (
    branch_no VARCHAR(4) PRIMARY KEY,
    name      VARCHAR(10)
);

CREATE TABLE addr_dtls (
    addr_no    NUMBER(4) PRIMARY KEY,
    code_no   VARCHAR(4),
    addr_type VARCHAR(1),
    add1      VARCHAR(10),
    addr2     VARCHAR(10),
    city      VARCHAR(10),
    state     VARCHAR(10),
    pincode   NUMBER(4),
    FOREIGN KEY ( code_no )
        REFERENCES branch_mstr ( branch_no )
);

insert into branch_mstr values('B101','Vastrapur');
insert into branch_mstr values('B102','RTO');
insert into branch_mstr values('B103','Shahibaug');
select * from branch_mstr;

insert into addr_dtls values(201,'B101','H','Vastrapur','Office','Ahmedabad','Gujrat',3850);
insert into addr_dtls values(202,'B102','B','RTO','Office','Ahmedabad','Gujrat',3827);
select * from addr_dtls;

create view vw_branch_addr as select branch_no,name,addr_no,pincode from branch_mstr,addr_dtls where branch_mstr.branch_no = addr_dtls.code_no; 
select * from vw_branch_addr;

update vw_branch_addr set pincode = 3854 where branch_no = 'B101';

create view vw_branch_mstr as select branch_no, name from branch_mstr;
select * from vw_branch_mstr;

insert into vw_branch_mstr values('B104','Maninagar');
delete from vw_branch_mstr where branch_no = 'B104';

create user botx_imca_d identified by botx_imca_d;
grant create session, create table to "BOTX_IMCA_D";
grant select on vw_branch_mstr to "BOTX_IMCA_D";
grant insert on vw_branch_mstr to "BOTX_IMCA_D";


