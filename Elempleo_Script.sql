--En este script realizamos las tablas limpias
--En otro script realizamos las insersiones de las tablas
--En otro script respondemos las preguntas
--En otro script realizo mis tres vistas con mis tres funciones
--Quiero agregar disparadores (maybe para unos detallitos)

-- TABLAS
CREATE TABLE TiposDeIdentificación (
	idIdentificación INT,
	nombre VARCHAR(100) NOT NULL,
	descripción VARCHAR(100), --OPCIONAL
	PRIMARY KEY(idIdentificación)
);

CREATE TABLE NivelDeEstudios (
	idNivelEstudio INT, 
	nombre VARCHAR(100) NOT NULL,
	descripción VARCHAR(100),
	PRIMARY KEY (idNivelEstudio)
);

CREATE TABLE Membresias (
	idMembresia INT, 
	nombre VARCHAR(100) NOT NULL,
	descripción VARCHAR(100) NOT NULL,
	PRIMARY KEY (idMembresia)
);

CREATE TABLE EstadosDelPerfil(
	idEstado INT,
	nombre VARCHAR(100) NOT NULL,
	PRIMARY KEY (idEstado)
);

ALTER TABLE EstadosDelPerfil
ADD COLUMN descripcion VARCHAR(100)

CREATE TABLE Candidatos (
	idCandidato SERIAL,
	numeroIdentificación INT UNIQUE NOT NULL, --Unico
	nombre VARCHAR(100) NOT NULL,
	apellido VARCHAR(100) NOT NULL,
	fechaNacimiento DATE CHECK (fechaNacimiento <= CURRENT_DATE - INTERVAL '18 years') NOT NULL, --Comprobar que sea mayor de 18 años
	contraseña VARCHAR(100) NOT NULL,
	direccionResidencia VARCHAR(100) NULL,
	correo VARCHAR(100) NOT NULL,
	sexo VARCHAR(30) CHECK(sexo IN ('M', 'F')) NOT NULL,
	idTipoIdentificación INT NOT NULL,
	idNivelEstudio INT,
	idMembresia INT,
	idEstadoPerfil INT NOT NULL,
	PRIMARY KEY (idCandidato),
	--llaveS foraneas
	FOREIGN KEY (idTipoIdentificación) REFERENCES TiposDeIdentificación (idIdentificación),
	FOREIGN KEY (idNivelEstudio) REFERENCES NivelDeEstudios(idNivelEstudio),
	FOREIGN KEY (idMembresia) REFERENCES Membresias(idMembresia),
	FOREIGN KEY (idEstadoPerfil) REFERENCES EstadosDelPerfil(idEstado)
);

CREATE TABLE Salarios (
	idSalario SERIAL,
	monto VARCHAR(100) NOT NULL,
	PRIMARY KEY (idSalario)
);

CREATE TABLE Empresas (
	idEmpresa SERIAL,
	nombre VARCHAR(100) NOT NULL,
	pagina_Web VARCHAR(100) UNIQUE,
	PRIMARY KEY (idEmpresa)
);

CREATE TABLE AreasDeTrabajo (
	idAreaDeTrabajo SERIAL,
	nombre VARCHAR(100) NOT NULL,
	PRIMARY KEY (idAreaDeTrabajo)
);

CREATE TABLE Ciudades (
	idCiudad SERIAL,
	nombre VARCHAR(100) NOT NULL,
	PRIMARY KEY (idCiudad)
);

CREATE TABLE Modalidades (
	idModalidad INT,
	nombre VARCHAR(100) NOT NULL,
	PRIMARY KEY (idModalidad)
);

CREATE TABLE OfertasLaborales (
	idOfertaLaboral SERIAL,
	tituloPuesto VARCHAR(100) NOT NULL,
	idSalario INT NOT NULL,
	idEmpresa INT NOT NULL,
	idAreaTrabajo INT NOT NULL,
	idCiudad INT NOT NULL,
	idModalidad INT NOT NULL,
	fechaPublicación DATE CHECK (fechaPublicación <= CURRENT_DATE) NOT NULL, --CHECK que diga que debe ser menor o igual al dia actual
	fechaVencimiento DATE NOT NULL, --Hasta cuando el candidato se puede postular
	PRIMARY KEY (idOfertaLaboral),
	FOREIGN KEY (idSalario) REFERENCES Salarios (idSalario),
	FOREIGN KEY (idEmpresa) REFERENCES Empresas (idEmpresa),
	FOREIGN KEY (idAreaTrabajo) REFERENCES AreasDeTrabajo (idAreaDeTrabajo),
	FOREIGN KEY (idCiudad) REFERENCES Ciudades (idCiudad),
	FOREIGN KEY (idModalidad) REFERENCES Modalidades (idModalidad)
);

CREATE TABLE Titulos (
	idTitulo SERIAL,
	nombre VARCHAR(100),
	descripción VARCHAR(100),
	PRIMARY KEY (idTitulo)
);

CREATE TABLE EstadosDeEstudios (
	idEstadoEstudio SERIAL,
	nombre VARCHAR(100) NOT NULL,
	PRIMARY KEY (idEstadoEstudio)
);

CREATE TABLE AreasDeEstudio (
	idAreaDeEstudio SERIAL,
	nombre VARCHAR(100) NOT NULL,
	descripción VARCHAR(45),
	PRIMARY KEY (idAreaDeEstudio)
);

CREATE TABLE TiposDeInstituciones (
	idTipoInstitución INT,
	nombre VARCHAR (100) NOT NULL,
	PRIMARY KEY (idTipoInstitución)
);

CREATE TABLE Instituciones (
	idInstitución SERIAL,
	nombre VARCHAR(100) NOT NULL,
	idTipoInstitución int NOT NULL,
	PRIMARY KEY (idInstitución),
	FOREIGN KEY (idTipoInstitución) REFERENCES TiposDeInstituciones (idTipoInstitución)
);

CREATE TABLE Estudios (
	idEstudio SERIAL,
	fechaInicio DATE NOT NULL,
	fechaFinalización DATE CHECK (fechaFinalización <= CURRENT_DATE),
	idInstitución INT NOT NULL,
	idTitulo INT,
	idEstadoEstudio INT NOT NULL,
	idNivelEstudio INT NOT NULL,
	idCiudad INT NOT NULL,
	idAreaEstudio INT NOT NULL,
	PRIMARY KEY (idEstudio),
	FOREIGN KEY (idInstitución) REFERENCES Instituciones (idInstitución),
	FOREIGN KEY (idTitulo) REFERENCES Titulos (idTitulo),
	FOREIGN KEY (idEstadoEstudio) REFERENCES EstadosDeEstudios (idEstadoEstudio),
	FOREIGN KEY (idNivelEstudio) REFERENCES NivelDeEstudios(idNivelEstudio),
	FOREIGN KEY (idCiudad) REFERENCES Ciudades (idCiudad),
	FOREIGN KEY (idAreaEstudio) REFERENCES AreasDeEstudio (idAreaDeEstudio)
);

CREATE TABLE PerfilesLaborales (
	idPerfilLaboral SERIAL,
	descripciÓn VARCHAR(100) NOT NULL,
	añosExperiencia INT NOT NULL DEFAULT '0', --valor por defecto.
	movilidadLaboral VARCHAR (100),
	salarioAlQueAspira INT NOT NULL,
	PRIMARY KEY (idPerfilLaboral),
	FOREIGN KEY (salarioAlQueAspira) REFERENCES Salarios (idSalario)
);

CREATE TABLE Profesiones (
	idProfesion SERIAL,
	nombre VARCHAR(100) NOT NULL,
	descripción VARCHAR (100),
	PRIMARY KEY (idProfesion)
);

CREATE TABLE HojasDeVida (
	idHojaDeVida SERIAL,
	idEstudio INT,
	idCandidato INT NOT NULL,
	idPerfilLaboral INT NOT NULL,
	idProfesion INT,
	PRIMARY KEY (idHojaDeVida),
	FOREIGN KEY (idEstudio) REFERENCES Estudios (idEstudio),
	FOREIGN KEY (idCandidato) REFERENCES Candidatos (idCandidato),
	FOREIGN KEY (idPerfilLaboral) REFERENCES PerfilesLaborales (idPerfilLaboral),
	FOREIGN KEY (idProfesion) REFERENCES Profesiones(idProfesion)
);

CREATE TABLE Postulaciones (
	fechaPostulación DATE NOT NULL,
	idOfertaLaboral INT,
	idCandidato INT,
	PRIMARY KEY (idOfertaLaboral, idCandidato),
	FOREIGN KEY (idOfertaLaboral) REFERENCES OfertasLaborales (idOfertaLaboral),
	FOREIGN KEY (idCandidato) REFERENCES Candidatos (idCandidato)
);

CREATE TABLE EstadosPostulación (
	idEstadoPostulacion INT,
	nombre VARCHAR (100) NOT NULL,
	descripción VARCHAR (100),
	PRIMARY KEY (idEstadoPostulacion)
);

CREATE TABLE ProcesosCandidato (
	fechaEstablecida DATE NOT NULL,
	idOfertaLaboral INT,
	idCandidato INT,
	idEstadoPostulacion INT,
	PRIMARY KEY (idOfertaLaboral, idCandidato, idEstadoPostulacion),
	FOREIGN KEY (idOfertaLaboral) REFERENCES OfertasLaborales (idOfertaLaboral),
	FOREIGN KEY (idCandidato) REFERENCES Candidatos (idCandidato),
	FOREIGN KEY (idEstadoPostulacion) REFERENCES EstadosPostulación (idEstadoPostulacion)
);

CREATE TABLE ProfesionesEnOfertasLaborales (
	idProfesion INT,
	idOfertaLaboral INT,
	PRIMARY KEY (idProfesion, idOfertaLaboral),
	FOREIGN KEY (idProfesion) REFERENCES Profesiones (idProfesion),
	FOREIGN KEY (idOfertaLaboral) REFERENCES OfertasLaborales (idOfertaLaboral)
);

CREATE TABLE TiposDeTelefono (
	idTipoTelefono INT,
	nombre VARCHAR (100) NOT NULL,
	PRIMARY KEY (idTipoTelefono)
);

CREATE TABLE Telefonos (
	idTelefono SERIAL,
	numeros VARCHAR (45),
	idTipoTelefono INT,
	PRIMARY KEY (idTelefono),
	FOREIGN KEY (idTipoTelefono) REFERENCES TiposDeTelefono (idTipoTelefono)
);

CREATE TABLE telefonosDelCandidato (
	idCandidato INT,
	idTelefono INT,
	PRIMARY KEY (idCandidato , idTelefono),
	FOREIGN KEY (idCandidato) REFERENCES Candidatos (idCandidato),
	FOREIGN KEY (idTelefono) REFERENCES Telefonos (idTelefono)
);

CREATE TABLE Sectores (
	idSector SERIAL,
	nombre VARCHAR (100) NOT NULL,
	PRIMARY KEY (idSector)
);

CREATE TABLE SectoresPorEmpresa (
	idSector INT,
	idEmpresa INT,
	PRIMARY KEY (idSector, idEmpresa),
	FOREIGN KEY (idSector) REFERENCES Sectores (idSector),
	FOREIGN KEY (idEmpresa) REFERENCES Empresas (idEmpresa)
);

CREATE TABLE Noticias (
	idNoticia SERIAL,
	titulo VARCHAR (100) NOT NULL,
	descripción VARCHAR (500) NOT NULL,
	cuerpo VARCHAR (500) NOT NULL,
	FechaPublicación DATE,
	PRIMARY KEY (idNoticia)
);

CREATE TABLE ConsejosLaborales (
	idConsejoLaboral INT,
	PRIMARY KEY (idConsejoLaboral),
	FOREIGN KEY (idConsejoLaboral) REFERENCES Noticias (idNoticia)
);

CREATE TABLE NoticiasMundoEmpresarial (
	idMundoEmpresarial INT,
	PRIMARY KEY (idMundoEmpresarial),
	FOREIGN KEY (idMundoEmpresarial) REFERENCES Noticias (idNoticia)
);

CREATE TABLE InvestigacionesLaborales (
	idInvestigacionLaboral INT,
	PRIMARY KEY (idInvestigacionLaboral),
	FOREIGN KEY (idInvestigacionLaboral) REFERENCES Noticias (idNoticia)
);

CREATE TABLE TendenciasLaborales (
	idTendenciaLaboral INT,
	PRIMARY KEY (idTendenciaLaboral),
	FOREIGN KEY (idTendenciaLaboral) REFERENCES Noticias (idNoticia)
);

CREATE TABLE ComentariosNoticias (
	idCandidato INT,
	idNoticia INT,
	PRIMARY KEY (idCandidato, idNoticia),
	FOREIGN KEY (idCandidato) REFERENCES Candidatos (idCandidato),
	FOREIGN KEY (idNoticia) REFERENCES Noticias (idNoticia)
);

CREATE TABLE NoticiasDeOfertasLaborales (
	idOfertaLaboral INT,
	idNoticia INT,
	PRIMARY KEY (idOfertaLaboral, idNoticia),
	FOREIGN KEY (idOfertaLaboral) REFERENCES OfertasLaborales (idOfertaLaboral),
	FOREIGN KEY (idNoticia) REFERENCES Noticias (idNoticia)
);

