--membuat database baru
CREATE DATABASE TokoRetailDB;
GO

--Gunakan DB TokoREtailDB
USE TokoRetailDB;
GO

--membuat tabel kategori
CREATE TABLE KategoriProduk (
	KategoriID INT IDENTITY(1,1) PRIMARY KEY,
	SKU VARCHAR(15),
	NamaKategori VARCHAR(100) NOT NULL UNIQUE,
);
GO

--2. membuat tabel produk
CREATE TABLE Produk (
	ProdukID INT IDENTITY(1001, 1) PRIMARY KEY,
	SKU VARCHAR(20) NOT NULL UNIQUE,
	NamaProduk VARCHAR(150) NOT NULL,
	Harga DECIMAL(10,2) NOT NULL,
	Stok INT NOT NULL,
	KategoriID INT NULL,

	--cara menulis constraint
	--CONSTRAINT nama_constraint jenis_constraint (nama kolom yg akan ditambah constraint)
	CONSTRAINT CHK_HargaPositif CHECK (Harga >= 0),
	CONSTRAINT CHK_StokPositif CHECK (Stok>= 0),
	CONSTRAINT FK_Produk_Kategori 
	FOREIGN KEY (KategoriID)
	REFERENCES KategoriProduk (KategoriID)
);
GO

--3. membuat tabel pelanggan
CREATE TABLE Pelanggan (
	PelangganID INT IDENTITY(1,1) PRIMARY KEY,
	NamaDepan VARCHAR(50) NOT NULL,
	NamaBelakang VARCHAR(50) NULL,
	Email VARCHAR(100)NOT NULL UNIQUE,
	NoTelepon VARCHAR(20) NULL,
	TanggalDaftar DATE DEFAULT GETDATE()
);
GO

--membuat tabel PesanHeader
CREATE TABLE PesananHeader (
	PesananID INT IDENTITY(50001, 1) PRIMARY KEY,
	PelangganID INT NOT NULL,
	TanggalPesanan DATETIME2 DEFAULT GETDATE(),
	StatusPesanan VARCHAR(20) NOT NULL,

	CONSTRAINT CHK_StatusPesanan CHECK 
	(StatusPesanan IN('Baru', 'Proses', 'Selesai', 'Batal')),
	CONSTRAINT FK_Pesanan_Pelanggan 
	FOREIGN KEY (PelangganID)
	REFERENCES Pelanggan(PelangganID)
);
GO

--membuat tabel Pesanan Detail
CREATE TABLE PesananDetail(
	PesananDetailID INT IDENTITY(1,1) PRIMARY KEY,
	PesananID INT NOT NULL,
	ProdukID INT NOT NULL,
	Jumlah INT NOT NULL,
	HargaSatuan DECIMAL(10, 2) NOT NULL,

	CONSTRAINT CHK_JumlahPositif CHECK (Jumlah>0),
	--FK PesananDetail & PesananHeader
	CONSTRAINT FK_Detail_Header
	FOREIGN KEY (PesananID)
	REFERENCES PesananHeader(PesananID)
	ON DELETE CASCADE, --jika header dihapus, detal juga ikut terhapus

	CONSTRAINT FK_DEtail_Produk
		FOREIGN KEY (ProdukID)
		REFERENCES Produk (ProdukID)
);
GO

--menambah Data ke tabel pelanggan
INSERT INTO Pelanggan(NamaDepan, NamaBelakang, Email, NoTelepon)
VALUES
('BUdi', 'santoso', 'budi.santoso@gmail.com', '887654321'),
('Citra', 'Lestari', 'citra.@email.com', NULL);

--verifikasi data
PRINT 'Data Pelanggan:';
SELECT *
FROM Pelanggan;

--menambahkan data ke tabel produk
INSERT INTO KategoriProduk (NamaKategori)
VALUES
('Elektronik'),
('Buku'),
('Pakaian');

PRINT 'Data Kategori:';
SELECT *
FROM KategoriProduk;

--menambahkan data ke tabel produk
INSERT INTO Produk (SKU, NamaProduk, Harga, Stok, KategoriID)
VALUES
('ELEC-001', 'Laptop Pro', 15000000.00, 50, 1),
('PAK-001', 'Kaos Polos Putih', 75000.00, 200, 2);

PRINT 'Data Produk:';
SELECT *
FROM Produk;

--mencoba pelanggan unique
INSERT INTO Pelanggan (NamaDepan, Email)
VALUES ('vickaaa', 'budi.santoso@gmail.com');