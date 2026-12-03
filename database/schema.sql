create type jenis_role as enum ('admin', 'petugas', 'petani');
create type jenis_satuan as enum ('kg', 'gram', 'liter', 'ml', 'sachet', 'pcs');
create type jenis_status_permintaan as enum ('menunggu', 'disetujui', 'ditolak', 'diproses', 'selesai');


create table kategori (
id_kategori   serial primary key,
nama_kategori varchar(50) not null unique
);

create table role (
id_role   serial primary key,
nama_role jenis_role not null unique
);

create table alamat (
id_alamat serial       primary key,
jalan     varchar(150) not null,
desa      varchar(50)  not null,
kecamatan varchar(50)  not null,
kabupaten varchar(50)  not null
);


create table pemasok (
id_pemasok   serial       primary key,
nama_pemasok varchar(100) not null unique,
no_hp        varchar(15)  not null unique,
id_alamat    int          not null,
foreign key (id_alamat) references alamat(id_alamat)
);

create table users (
id_users  serial       primary key,
nama      varchar(100) not null,
username  varchar(50)  not null unique,
password  varchar(15)  not null,
no_hp     varchar(15)  not null unique,
status    bool         not null default true,
id_role   int          not null,
id_alamat int          not null,
foreign key (id_role)   references role(id_role),
foreign key (id_alamat) references alamat(id_alamat)
);

create table barang (
id_barang     serial        primary key,
nama_barang   varchar(100)  not null,
harga         decimal(12,2) not null,
satuan        jenis_satuan  not null,
stok          integer       not null default 0,
batas_minimum integer       not null,
id_kategori   int           not null,
id_pemasok    int,
foreign key (id_kategori) references kategori(id_kategori),
foreign key (id_pemasok)  references pemasok(id_pemasok)
);

create table permintaan (
id_permintaan serial                  primary key,
jumlah        integer                 not null,
keperluan     varchar(255)            not null,
tanggal       date                    not null,
status        jenis_status_permintaan not null default 'menunggu',
id_users      int                     not null,
id_barang     int                     not null,
foreign key (id_users)  references users(id_users),
foreign key (id_barang) references barang(id_barang)
);

create table transaksi (
id_transaksi    serial      primary key,
jenis_transaksi varchar(20) not null,
tanggal         date        not null,
id_users        int         not null,
id_permintaan   int,
foreign key (id_users)      references users(id_users),
foreign key (id_permintaan) references permintaan(id_permintaan)
);

create table detail_transaksi (
id_detail_transaksi serial        primary key,
jumlah              integer       not null,
harga_satuan        decimal(12,2) not null,
tgl_kadaluwarsa     date,
sisa                integer       not null default 0,
id_barang           int           not null,
id_transaksi        int           not null,
foreign key (id_barang)    references barang(id_barang),
foreign key (id_transaksi) references transaksi(id_transaksi)
);
