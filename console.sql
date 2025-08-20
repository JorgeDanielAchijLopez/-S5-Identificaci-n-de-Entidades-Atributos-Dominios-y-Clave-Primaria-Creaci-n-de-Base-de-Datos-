DROP TABLE IF EXISTS Vehiculo CASCADE;
DROP TABLE IF EXISTS Lote_importacion CASCADE;
DROP TABLE IF EXISTS Concesionario CASCADE;
CREATE TABLE Lote_importacion (
    placa VARCHAR(20) PRIMARY KEY,
    fecha_llegada DATE,
    pais_de_origen VARCHAR(100)
);
CREATE TABLE Concesionario (
    codigo_concesionario VARCHAR(20) PRIMARY KEY,
    nombre_comercial VARCHAR(200),
    direccion VARCHAR(255),
    persona_de_contacto VARCHAR(100)
);
CREATE TABLE Vehiculo (
    id_vehiculo SERIAL PRIMARY KEY,
    modelo VARCHAR(100),
    marca VARCHAR(100),
    año_de_fabricacion INT,
    velocidad_maxima INT,
    precio DECIMAL(10,2),
    codigo_lote VARCHAR(20),
    codigo_concesionario VARCHAR(20),
    FOREIGN KEY (codigo_lote) REFERENCES Lote_importacion(placa),
    FOREIGN KEY (codigo_concesionario) REFERENCES Concesionario(codigo_concesionario)
);
INSERT INTO Lote_importacion VALUES
('P050MK', '2023-05-12', 'Japón'),
('P03000', '2023-07-20', 'Alemania');

INSERT INTO Concesionario VALUES
('C001', 'Autos GT', 'Av. Reforma 123', 'Carlos Pérez'),
('C002', 'Concesionaria Honda', 'Calle Central 456', 'María López');

INSERT INTO Vehiculo (modelo, marca, año_de_fabricacion, velocidad_maxima, precio, codigo_lote, codigo_concesionario)
VALUES
('Civic', 'Honda', 2023, 200, 25000, 'P050MK', 'C002'),
('Supra sin faro', 'Toyota', 2022, 250, 40000, 'P03000', 'C001');
SELECT * FROM Vehiculo;
SELECT * FROM Concesionario;
SELECT * FROM Lote_importacion;



