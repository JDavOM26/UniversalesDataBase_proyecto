--Gestión de usuarios

CREATE TABLE usuario (
    id_usuario NUMBER PRIMARY KEY,
    username   VARCHAR2(50) NOT NULL,
    password   VARCHAR2(255) NOT NULL,
    rol        VARCHAR2(50) NOT NULL
);

ALTER TABLE usuario add imagen clob;


CREATE TABLE paquete (
    id_paquete          NUMBER PRIMARY KEY,
    nombre              VARCHAR2(50) NOT NULL,
    gasto_emision       NUMBER NOT NULL,
    comision_venta      NUMBER NOT NULL,
    prima_neta          NUMBER NOT NULL,
    prima_total_sin_iva NUMBER NOT NULL,
    prima_total_con_iva NUMBER NOT NULL,
    estado VARCHAR2(10) 
);

--Para clientes y Polizas
CREATE TABLE cliente (
    id_cliente       NUMBER PRIMARY KEY,
    primer_nombre    VARCHAR2(50) NOT NULL,
    segundo_nombre   VARCHAR2(50),
    tercer_nombre    VARCHAR2(50),
    apellido_primero VARCHAR2(50) NOT NULL,
    apellido_segundo VARCHAR2(50),
    apellido_tercero VARCHAR2(50),
    nit              VARCHAR2(50) UNIQUE NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    dpi              VARCHAR2(50) UNIQUE NOT NULL,
    genero           VARCHAR2(50) NOT NULL
);

CREATE TABLE cliente_direccion (
    id_cliente_direccion NUMBER PRIMARY KEY,
    id_cliente           NUMBER NOT NULL,
    direccion            VARCHAR2(100) NOT NULL,
    tipo_direccion       VARCHAR2(100) NOT NULL,
    CONSTRAINT fk_cliente_direccion FOREIGN KEY ( id_cliente )
        REFERENCES cliente ( id_cliente )
);

CREATE TABLE telefono_cliente (
    id_telefono NUMBER PRIMARY KEY,
    telefono    VARCHAR2(50) NOT NULL,
    id_cliente  NUMBER NOT NULL,
    CONSTRAINT fk_cliente FOREIGN KEY ( id_cliente )
        REFERENCES cliente ( id_cliente )
);

CREATE TABLE correo_cliente (
    id_correo  NUMBER PRIMARY KEY,
    email      VARCHAR2(50) NOT NULL,
    id_cliente NUMBER NOT NULL,
    CONSTRAINT fk_cliente_correo FOREIGN KEY ( id_cliente )
        REFERENCES cliente ( id_cliente )
);

CREATE TABLE poliza (
    id_poliza           NUMBER PRIMARY KEY,
    --NOMBRE POLIZA
    nombre_poliza       VARCHAR2(50) NOT NULL,
    estado              VARCHAR2(100) NOT NULL,
    contratante         NUMBER NOT NULL,
    vendedor            NUMBER NOT NULL,
    prima_vendida_total NUMBER NOT NULL,
    id_paquete          NUMBER NOT NULL,
    fecha_creacion      DATE NOT NULL,
    fecha_vencimiento   DATE NOT NULL,
    CONSTRAINT fk_cliente_poliza FOREIGN KEY ( contratante )
        REFERENCES cliente ( id_cliente ),
    CONSTRAINT fk_paquete_poliza FOREIGN KEY ( id_paquete )
        REFERENCES paquete ( id_paquete ),
    CONSTRAINT fk_vendedor_poliza FOREIGN KEY ( vendedor )
        REFERENCES usuario ( id_usuario )
);

CREATE TABLE beneficiario (
    id_beneficiario  NUMBER PRIMARY KEY,
    primer_nombre    VARCHAR2(50) NOT NULL,
    segundo_nombre   VARCHAR2(50),
    tercer_nombre    VARCHAR2(50),
    apellido_primero VARCHAR2(50) NOT NULL,
    apellido_segundo VARCHAR2(50),
    apellido_tercero VARCHAR2(50),
    --PARTICIPACION
    participacion    NUMBER NOT NULL,
    genero           VARCHAR2(50) NOT NULL,
    parentesco       VARCHAR2(50) NOT NULL,
    id_poliza        NUMBER NOT NULL,
    CONSTRAINT fk_beneficiario_poliza FOREIGN KEY ( id_poliza )
        REFERENCES poliza ( id_poliza )
);

CREATE TABLE dependiente (
    id_dependiente   NUMBER PRIMARY KEY,
    primer_nombre    VARCHAR2(50) NOT NULL,
    segundo_nombre   VARCHAR2(50),
    tercer_nombre    VARCHAR2(50),
    apellido_primero VARCHAR2(50) NOT NULL,
    apellido_segundo VARCHAR2(50),
    apellido_tercero VARCHAR2(50),
    fecha_nacimiento DATE NOT NULL,
    parentesco       VARCHAR2(50) NOT NULL,
    id_poliza        NUMBER NOT NULL,
    CONSTRAINT fk_dependiente_poliza FOREIGN KEY ( id_poliza )
        REFERENCES poliza ( id_poliza )
);




--Facturacion
CREATE TABLE factura (
    id_factura     NUMBER PRIMARY KEY,
    id_poliza      NUMBER NOT NULL,
    fecha_emision  DATE NOT NULL,
    monto_total    NUMBER NOT NULL,
    CONSTRAINT fk_poliza_factura FOREIGN KEY ( id_poliza )
        REFERENCES poliza ( id_poliza )
);
--Reclamos
CREATE TABLE reclamo (
    id_reclamo            NUMBER PRIMARY KEY,
    id_cobertura          NUMBER NOT NULL,
    id_poliza             NUMBER NOT NULL,
    estado_reclamo        VARCHAR2(50) NOT NULL,
    ajustador             NUMBER NOT NULL,
    perito                NUMBER,
    monto_aprobado        NUMBER,
    observacion           VARCHAR2(100),
    fecha_siniestro       DATE NOT NULL,
    fecha_ingreso_reclamo DATE NOT NULL,
    --DATOS PERSONALES
    primer_nombre         VARCHAR2(50) NOT NULL,
    segundo_nombre        VARCHAR2(50),
    tercer_nombre         VARCHAR2(50),
    apellido_primero      VARCHAR2(50) NOT NULL,
    apellido_segundo      VARCHAR2(50),
    apellido_tercero      VARCHAR2(50),
    fecha_decision_perito DATE,
    CONSTRAINT fk_poliza_reclamo FOREIGN KEY ( id_poliza )
        REFERENCES poliza ( id_poliza ),
    CONSTRAINT fk_perito_reclamo FOREIGN KEY ( perito )
        REFERENCES usuario ( id_usuario ),
    CONSTRAINT fk_ajustador_reclamo FOREIGN KEY ( ajustador )
        REFERENCES usuario ( id_usuario )
);


CREATE TABLE cobertura (
    id_cobertura        NUMBER PRIMARY KEY,
    nombre              VARCHAR2(50) NOT NULL,
    suma_asegurada      NUMBER NOT NULL,
    gasto_emision       NUMBER NOT NULL,
    comision_venta      NUMBER NOT NULL,
    prima_neta          NUMBER NOT NULL,
    prima_total_sin_iva NUMBER NOT NULL,
    prima_total_con_iva NUMBER NOT NULL,
    estado VARCHAR2(10) 
);

CREATE TABLE poliza_cobertura (
    id_poliza_cobertura       NUMBER PRIMARY KEY,
    id_poliza                 NUMBER NOT NULL,
    id_cobertura              NUMBER NOT NULL,
    nombre                    VARCHAR2(50) NOT NULL,
    suma_asegurada_disponible NUMBER NOT NULL,
    gasto_emision             NUMBER NOT NULL,
    comision_venta            NUMBER NOT NULL,
    prima_neta                NUMBER NOT NULL,
    prima_total_sin_iva       NUMBER NOT NULL,
    prima_total_con_iva       NUMBER NOT NULL,
    suma_asegurada NUMBER,
    CONSTRAINT fk_poliza_cobertura FOREIGN KEY ( id_poliza )
        REFERENCES poliza ( id_poliza ),
    CONSTRAINT fk_cobertura_poliza FOREIGN KEY ( id_cobertura )
        REFERENCES cobertura ( id_cobertura )
);

CREATE TABLE paquete_cobertura (
    id_paquete_cobertura NUMBER PRIMARY KEY,
    id_paquete           NUMBER NOT NULL,
    id_cobertura         NUMBER NOT NULL,
    CONSTRAINT fk_paquete FOREIGN KEY ( id_paquete )
        REFERENCES paquete ( id_paquete ),
    CONSTRAINT fk_cobertura FOREIGN KEY ( id_cobertura )
        REFERENCES cobertura ( id_cobertura )
);

CREATE SEQUENCE usuario_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE cliente_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE beneficiario_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE dependiente_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE poliza_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE telefono_cliente_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE cliente_direccion_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE correo_cliente_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE factura_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE reclamo_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE cobertura_sq MINVALUE 1 MAXVALUE 9999999999 START WITH 1 INCREMENT BY 1;

CREATE SEQUENCE paquete_sq MINVALUE 2 MAXVALUE 9999999999 START WITH 2 INCREMENT BY 1;

COMMIT;