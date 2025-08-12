-- Tabla de roles
CREATE TABLE rol_usuario (
    id_rol SERIAL PRIMARY KEY,
    rol VARCHAR(20) NOT NULL
);

-- Tabla de usuarios (PK es email)
CREATE TABLE usuario (
    email VARCHAR(100) PRIMARY KEY,
    cedula CHAR(10) NOT NULL,
    nombres VARCHAR(50) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    celular VARCHAR(20) NOT NULL,
    contrasena VARCHAR(200) NOT NULL,
    bool_status BOOLEAN NOT NULL,
    id_rol INT NOT NULL,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NULL,
    deleted_at TIMESTAMP NULL,
    FOREIGN KEY (id_rol) REFERENCES rol_usuario(id_rol)
);

-- Tipos de notificación
CREATE TABLE tipo_notificacion (
    id_tipo SERIAL PRIMARY KEY,
    descripcion VARCHAR(15) NOT NULL
);

-- Tipos de códigos
CREATE TABLE tipo_codigo (
    id_tipo_codigo SERIAL PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

-- Códigos
CREATE TABLE codigo (
    id_codigo SERIAL PRIMARY KEY,
    id_tipo_codigo INT NOT NULL,
    codigo CHAR(6) NOT NULL,
    bool_status BOOLEAN NOT NULL,
    created_at TIMESTAMP NOT NULL,
    expired_at TIMESTAMP NOT NULL,
    FOREIGN KEY (id_tipo_codigo) REFERENCES tipo_codigo(id_tipo_codigo)
);

-- Notificaciones (relación 1:1 con código)
CREATE TABLE notificacion (
    id_notificacion SERIAL PRIMARY KEY,
    send_at TIMESTAMP NOT NULL,
    id_tipo INT NOT NULL,
    id_codigo INT UNIQUE,  -- 1:1 con codigo
    FOREIGN KEY (id_tipo) REFERENCES tipo_notificacion(id_tipo),
    FOREIGN KEY (id_codigo) REFERENCES codigo(id_codigo)
);

-- Contactos (cada contacto pertenece a un usuario)
CREATE TABLE contacto (
    id_contacto SERIAL PRIMARY KEY,
    id_usuario VARCHAR(100) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    celular VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(email)
);

-- Registro geográfico (cada registro pertenece a un usuario)
CREATE TABLE registro_geografico (
    id_rgeografico SERIAL PRIMARY KEY,
    id_usuario VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(150) NOT NULL,
    fecha_hora TIMESTAMP NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(email)
);

-- Registro fisiológico
CREATE TABLE registro_fisiologico (
    id_rfisiologico SERIAL PRIMARY KEY,
    id_usuario VARCHAR(100) NOT NULL,
    temperatura DECIMAL(4,2) NOT NULL,
    sudoracion INT NOT NULL,
    ritmo_cardiaco INT NOT NULL,
    created_at TIMESTAMP NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(email)
);

-- Audios
CREATE TABLE audio (
    id_audio SERIAL PRIMARY KEY,
    path_audio VARCHAR(200) NOT NULL,
    id_usuario VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(email)
);

-- Tipos de configuración
CREATE TABLE tipo_configuracion (
    id_tipo_config SERIAL PRIMARY KEY
);

-- Configuración (relación 1:N con usuario)
CREATE TABLE configuracion (
    id_config SERIAL PRIMARY KEY,
    id_tipo_config INT NOT NULL,
    id_usuario VARCHAR(100) NOT NULL,
    bool_status BOOLEAN NOT NULL,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NULL,
    FOREIGN KEY (id_tipo_config) REFERENCES tipo_configuracion(id_tipo_config),
    FOREIGN KEY (id_usuario) REFERENCES usuario(email)
);

-- Logs del sistema
CREATE TABLE registro_log (
    id_log SERIAL PRIMARY KEY,
    quien VARCHAR(100) NOT NULL,
    accion VARCHAR(10) NOT NULL,
    entidad_afectada VARCHAR(50) NOT NULL,
    fecha TIMESTAMP NOT NULL,
    extra_data JSONB NOT NULL
);

-- Relación N:M entre usuario y notificación
CREATE TABLE usuario_notificacion (
    id_usuario VARCHAR(100) NOT NULL,
    id_notificacion INT NOT NULL,
    PRIMARY KEY (id_usuario, id_notificacion),
    FOREIGN KEY (id_usuario) REFERENCES usuario(email),
    FOREIGN KEY (id_notificacion) REFERENCES notificacion(id_notificacion)
);

-- Relación N:M entre notificación y contacto
CREATE TABLE notificacion_contacto (
    id_notificacion INT NOT NULL,
    id_contacto INT NOT NULL,
    PRIMARY KEY (id_notificacion, id_contacto),
    FOREIGN KEY (id_notificacion) REFERENCES notificacion(id_notificacion),
    FOREIGN KEY (id_contacto) REFERENCES contacto(id_contacto)
);
