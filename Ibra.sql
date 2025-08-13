MariaDB [(none)]> create database schoolDB;
Query OK, 1 row affected (0.003 sec)

MariaDB [(none)]> use schoolDB;
Database changed
MariaDB [schoolDB]> create table users(
    -> user_id int primary key auto_increment,
    -> username varchar(50) not null,
    -> pasword varchar(50) not null,
    -> created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    -> );
Query OK, 0 rows affected (0.035 sec)

    
MariaDB [schoolDB]> insert into users(username,pasword,created_at)
    -> values
    -> ("Ibra","miraji@34","2020-01-09");
Query OK, 1 row affected (0.009 sec)


MariaDB [schoolDB]> create table studentTB(
    -> student_id int primary key auto_increment,
    -> fullname varchar(50),
    -> age int not null,
    -> class varchar(21),
    -> parent_contact varchar(25),
    -> registration_date date default current_date
    -> );
Query OK, 0 rows affected (0.046 sec)

MariaDB [schoolDB]>  insert into studentTB(fullname,age,class,parent_contact,registration_date)
    -> values
    -> ("Juma Mgunda",23,"form two","0780689977","2020-06-02");
Query OK, 1 row affected (0.008 sec)


MariaDB [schoolDB]> create table feesTB(
    -> fee_id varchar(10) primary key,
    -> fee_type varchar(50),
    -> amount decimal(10,2) not null
    -> );
Query OK, 0 rows affected (0.036 sec)

MariaDB [schoolDB]> insert into feesTB(fee_id,fee_type,amount)
    -> values
    -> ("c001","tuition fee",134566.98);
Query OK, 1 row affected (0.012 sec)

    
MariaDB [schoolDB]> create table paymentTB(
    -> pay_id int primary key auto_increment,
    -> student_id int,
    -> fee_id varchar(10),
    -> amount_paid decimal(10,2),
    -> pay_date date DEFAULT CURRENT_DATE,
    -> foreign key(student_id) references studentTB(student_id),
    -> foreign key(fee_id) references feesTB(fee_id)
    -> );
Query OK, 0 rows affected (0.083 sec)

MariaDB [schoolDB]> insert into paymentTB(student_id,fee_id,amount_paid,pay_date)
    -> values
    -> (1,"c001",1435.7,"2020-10-08");
Query OK, 1 row affected (0.007 sec)


MariaDB [schoolDB]> create table school_ifoTB(
    -> school_id varchar(79) primary key,
    -> school_name varchar(23) not null,
    -> email varchar(23) not null,
    -> phone_no varchar(10) not null,
    -> address varchar(13)
    -> );
Query OK, 0 rows affected (0.039 sec)

        MariaDB [schoolDB]> insert into school_ifoTB(school_id,school_name,email,phone_no,address)
    -> values
    -> ("S1964","ILONGERO SEC SCHOOL","ILOboys800@gmail.com","0713507983","MAGOMENI");
Query OK, 1 row affected (0.009 sec)