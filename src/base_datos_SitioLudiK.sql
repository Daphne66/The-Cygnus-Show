-- ESTRUCTURA DE LA BASE DE DATOS
-- Incluye: usuarios, publicaciones, hitos, comentarios y suscriptores

-- Tabla de usuarios (equipo y moderadores)
CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  rol VARCHAR(20) NOT NULL DEFAULT 'editor' CHECK (rol IN ('admin', 'editor', 'moderador'))
);

-- Contenido principal (noticias, actualizaciones)
CREATE TABLE publicaciones (
  id SERIAL PRIMARY KEY,
  titulo VARCHAR(200) NOT NULL,
  contenido TEXT NOT NULL,
  autor_id INT NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  fecha_publicacion TIMESTAMP DEFAULT NOW(),
  tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('noticia', 'actualizacion', 'evento')),
  estado VARCHAR(20) DEFAULT 'borrador' CHECK (estado IN ('borrador', 'publicado', 'archivado'))
);

-- Seguimiento de avances del desarrollo
CREATE TABLE hitos_desarrollo (
  id SERIAL PRIMARY KEY,
  titulo VARCHAR(200) NOT NULL,
  descripcion TEXT,
  fecha_estimada DATE,
  completado BOOLEAN DEFAULT false,
  porcentaje_completado INT DEFAULT 0 CHECK (porcentaje_completado BETWEEN 0 AND 100),
  imagen_url VARCHAR(255)
);

-- Comunicación con usuarios
CREATE TABLE comentarios (
  id SERIAL PRIMARY KEY,
  publicacion_id INT NOT NULL REFERENCES publicaciones(id) ON DELETE CASCADE,
  usuario_id INT REFERENCES usuarios(id) ON DELETE SET NULL, -- Null para anónimos
  nombre_autor VARCHAR(100),
  contenido TEXT NOT NULL,
  fecha TIMESTAMP DEFAULT NOW(),
  aprobado BOOLEAN DEFAULT false
);

-- Newsletter
CREATE TABLE suscriptores (
  id SERIAL PRIMARY KEY,
  email VARCHAR(100) UNIQUE NOT NULL,
  fecha_registro TIMESTAMP DEFAULT NOW(),
  activo BOOLEAN DEFAULT true
);

-- Índices
CREATE INDEX idx_publicaciones_tipo ON publicaciones(tipo);
CREATE INDEX idx_publicaciones_estado ON publicaciones(estado);
CREATE INDEX idx_comentarios_aprobado ON comentarios(aprobado);
CREATE INDEX idx_usuarios_rol ON usuarios(rol);
