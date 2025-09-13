INSERT INTO TiposDeIdentificación (idIdentificación, nombre) VALUES
	(1, 'Cedula'),
	(2, 'Cedula Extranjería'),
	(3, 'Pasaporte'),
	(4, 'Permiso especial de permanencia');

INSERT INTO NivelDeEstudios (idNivelEstudio, nombre) VALUES
 (1, 'primaria/bachillerato'),
 (2, 'profesional-técnico-tecnólogo'),
 (3, 'postgrado');

 INSERT INTO Membresias (idMembresia, nombre, descripción) VALUES
(1, 'Gold', 'Tiene un costo de $229.000 con IVA incluido y tiene una vigencia de 1 año'),
(2, 'Silver', 'Tiene un costo de $99.000 con IVA incluido y tiene una vigencia de 6 meses');

INSERT INTO EstadosDelPerfil (idEstado, nombre) VALUES 
 (1, 'Privado'),
 (2, 'Publico');

UPDATE EstadosDelPerfil
SET descripcion = 'Si un empresa desea ver tu perfil sin que te postularas a una oferta para esa empresa no se puede'
WHERE idEstado = 1

UPDATE EstadosDelPerfil
SET descripcion = 'Cualquier empresa puede ver tu perfil asi no te postularas a una oferta de esa empresa'
WHERE idEstado = 2

INSERT INTO Candidatos (numeroIdentificación, nombre, apellido, fechaNacimiento, contraseña, direccionResidencia, correo, sexo, idTipoIdentificación, idNivelEstudio, idMembresia, idEstadoPerfil) VALUES
    (1012345678, 'Juan', 'Pérez', '1990-05-20', 'password123', 'Calle 123 #45-67', 'juan.perez@email.com', 'M', 1, 2, 1, 1),
    (1023456789, 'Ana', 'Gómez', '1985-08-15', 'pass456', 'Carrera 20 #10-50', 'ana.gomez@email.com', 'F', 2, 3, 2, 2),
    (1034567890, 'Carlos', 'López', '1992-02-10', 'pass789', 'Avenida 30 #20-15', 'carlos.lopez@email.com', 'M', 1, 1, NULL, 1),
    (1045678901, 'María', 'Rodríguez', '1987-12-05', 'pass1011', 'Calle 50 #30-25', 'maria.rodriguez@email.com', 'F', 3, 2, NULL, 2),
    (1056789012, 'Luis', 'Martínez', '1995-03-18', 'pass1213', 'Carrera 15 #8-55', 'luis.martinez@email.com', 'M', 1, NULL, 1, 1),
    (1067890123, 'Sofía', 'Ramírez', '1993-06-30', 'pass1415', 'Calle 40 #50-70', 'sofia.ramirez@email.com', 'F', 2, 3, 2, 2),
    (1078901234, 'Andrés', 'Torres', '1989-11-22', 'pass1617', 'Avenida 10 #45-20', 'andres.torres@email.com', 'M', 1, 1, NULL, 1),
    (1089012345, 'Laura', 'Sánchez', '1991-09-01', 'pass1819', 'Carrera 12 #30-10', 'laura.sanchez@email.com', 'F', 3, NULL, 1, 2),
    (1090123456, 'Miguel', 'Ortiz', '1994-07-14', 'pass2021', 'Calle 70 #20-30', 'miguel.ortiz@email.com', 'M', 2, 2, NULL, 1),
    (1101234567, 'Valentina', 'Cruz', '1990-04-25', 'pass2223', 'Avenida 80 #15-40', 'valentina.cruz@email.com', 'F', 1, 3, 2, 2);

 INSERT INTO Salarios (monto) VALUES 
    ('Menos de $1'),
    ('$1 a $1,5'),
    ('$1,5 a $2'),
    ('$2 a $2,5'),
    ('$2,5 a $3'),
    ('$3 a $3,5'),
    ('$3,5 a $4'),
    ('$4 a $4,5'),
    ('$4,5 a $5,5'),
    ('$5,5 a $6'),
    ('$6 a $8'),
    ('$8 a $10'),
    ('$10 a $12,5'),
    ('$12,5 a $15'),
    ('$15 a $18'),
    ('$18 a $21'),
    ('Más de $21'),
    ('A convenir');

INSERT INTO AreasDeTrabajo (nombre) VALUES
('Administrativa y financiera'),
('Archivo y documentación'),
('Auditoria, contraloría e inventoria'),
('Calidad (aseguramiento, gestión y afines)'),
('Comercial, ventas y telemercado'),
('Comercio exterior'),
('Compras e inventarios'),
('Construcción y obra'),
('Docencia'),
('Financiera: credito y atesoreria'),
('Gerencia general (Cargos corporativos)'),
('Instalación y reparaciones técnicas'),
('Investigación'),
('Jurídica'),
('Logistica y distribución'),
('Mantenimiento'),
('Mercadeo y publicidad'),
('Operaciones y procesos'),
('Producción'),
('Proyectos (análisis, desarrollo, gestión y afines'),
('Recepción'),
('Recursos humanos y administración del personal'),
('Redacción y generación de contenido'),
('Salud'),
('Secretariado'),
('Seguridad industrial, ambiental y ocupacional'),
('Servicio al ciente'),
('Servicios generales aseo y financia'),
('Sistemas y tecnologia'),
('Ventas');

INSERT INTO empresas (nombre, pagina_web) VALUES
('BANCO MUNDO MUJER', NULL),
('BANCO POPULAR', 'https://www.elempleo.com/co/sitio-empresarial/banco-popular?v2=true'),
('BANCO W S.A.', 'https://www.elempleo.com/co/sitio-empresarial/banco-w?v2=true'),
('BANCOLDEX', 'https://www.bancoldex.com'),
('BAVARIA S.A.', 'https://www.bavaria.co'),
('BAXTER', 'https://www.baxter.mx/es'),
('BDO AUDIT S.A.', 'https://www.bdo.com.co/es-co/inicio'),
('BIZAGI LATAM S.A.S', 'https://www.bizagi.com/es'),
('BUREAU VERITAS', 'https://www.elempleo.com/co/sitio-empresarial/bureau-veritas?v2=true'),
('C & M CONSULTORES S.A.S.', 'https://www.elempleo.com/co/base-empresarial/cm-consultores/26868'),
('CAFAM', 'https://www.elempleo.com/co/sitio-empresarial/cafam?v2=true'),
('CARACOL', 'https://www.elempleo.com/co/sitio-empresarial/caracol?v2=true'),
('CASALUKER', 'https://www.elempleo.com/co/sitio-empresarial/casa-luker?v2=true'),
('ALMAVIVA', 'https://www.almaviva.com.co/home'),
('ALPINA', NULL),
('ALPOPULAR S.A.', 'https://www.alpopular.com.co/home'),
('ALSEA', 'https://www.alsea.net'),
('ARTURO CALLE', 'https://www.arturocalle.com'),
('AUX COLPATRIA', 'https://www.elempleo.com/co/sitio-empresarial/axa-colpatria?v2=true'),
('AXON B2B MARKETING', 'https://www.axiomab2b.com'),
('BANCO CONFIARTE S.A', 'https://www.elempleo.com/co/sitio-empresarial/banco-contactar?v2=true'),
('BANCO DE BOGOTA', 'https://www.bancodebogota.com/personas'),
('BANCO DE LAS MICROFINANZAS BANCAMIA S.A', 'https://www.bancamia.com.co'),
('BANCO DE OCCIDENTE', 'https://www.elempleo.com/co/sitio-empresarial/banco-occidente?v2=true'),
('BANCO FINANDINA S.A.C.', 'https://www.bancofinandina.com');

INSERT INTO Ciudades (nombre) VALUES
('Bogotá'),
('Medellín'),
('Cali'),
('Barranquilla'),
('Cartagena'),
('Cúcuta'),
('Bucaramanga'),
('Pereira'),
('Manizales'),
('Santa Marta'),
('Ibagué'),
('Villavicencio'),
('Armenia'),
('Pasto'),
('Neiva'),
('Montería'),
('Popayán'),
('Sincelejo'),
('Riohacha'),
('Tunja'),
('Florencia'),
('Quibdó'),
('Valledupar'),
('San Andrés'),
('Mocoa'),
('Yopal'),
('Leticia'),
('Puerto Carreño'),
('Inírida'),
('Mitú');

INSERT INTO Profesiones (nombre, descripción) VALUES
('Médico', 'Profesional en el diagnóstico y tratamiento de enfermedades'),
('Ingeniero Civil', 'Experto en diseño y construcción de infraestructuras'),
('Abogado', 'Especialista en leyes y asesoría legal'),
('Contador', 'Profesional en la gestión de finanzas y contabilidad'),
('Docente', 'Encargado de impartir conocimientos en instituciones educativas'),
('Ingeniero de Sistemas', 'Especialista en desarrollo y mantenimiento de software'),
('Psicólogo', 'Profesional en el estudio y tratamiento de la conducta humana'),
('Enfermero', 'Cuida y asiste a pacientes en el área de salud'),
('Administrador de Empresas', 'Experto en la gestión de organizaciones y negocios'),
('Arquitecto', 'Diseña y supervisa proyectos de construcción y urbanismo'),
('Economista', 'Especialista en análisis de mercados y finanzas'),
('Periodista', 'Profesional de la comunicación e información'),
('Veterinario', 'Especialista en la salud de animales'),
('Fisioterapeuta', 'Profesional en rehabilitación física y motora'),
('Ingeniero Industrial', 'Experto en optimización de procesos productivos'),
('Farmacéutico', 'Profesional en la gestión de medicamentos y farmacia'),
('Nutricionista', 'Asesora en alimentación y salud nutricional'),
('Trabajador Social', 'Apoya y gestiona el bienestar social de comunidades'),
('Chef', 'Especialista en preparación y creación de alimentos'),
('Diseñador Gráfico', 'Crea contenido visual para comunicación y marketing');

INSERT INTO Modalidades (idModalidad, nombre) VALUES 
 (1, 'Hibrido'),
 (2, 'Presencial'),
 (3, 'Remoto');

 INSERT INTO OfertasLaborales (tituloPuesto, idSalario, idEmpresa, idAreaTrabajo, idCiudad, idModalidad, fechaPublicación, fechaVencimiento) VALUES
('Analista Financiero', 4, 6, 1, 10, 3, '2024-10-22', '2024-11-17'),
('Desarrollador de Software', 7, 3, 7, 2, 1, '2024-10-28', '2024-11-22'),
('Ingeniero de Sistemas', 10, 12, 5, 20, 2, '2024-10-19', '2024-11-17'),
('Contador Público', 4, 1, 20, 1, 1, '2024-10-26', '2024-11-23'),
('Gerente de Ventas', 2, 18, 16, 8, 3, '2024-10-27', '2024-11-13'),
('Especialista en Recursos Humanos', 2, 25, 14, 5, 1, '2024-10-19', '2024-11-13'),
('Técnico en Mantenimiento', 4, 14, 10, 3, 3, '2024-10-30', '2024-11-22'),
('Consultor de Negocios', 3, 11, 25, 19, 2, '2024-10-29', '2024-11-16'),
('Auxiliar Administrativo', 2, 17, 23, 26, 1, '2024-10-18', '2024-11-13'),
('Coordinador de Logística', 1, 8, 4, 9, 3, '2024-10-22', '2024-11-15'),
('Asistente de Marketing', 3, 7, 19, 28, 2, '2024-10-20', '2024-11-11'),
('Diseñador Gráfico', 5, 13, 12, 6, 2, '2024-10-23', '2024-11-19'),
('Jefe de Producción', 5, 20, 17, 4, 3, '2024-10-30', '2024-11-19'),
('Supervisor de Calidad', 1, 23, 29, 15, 1, '2024-10-30', '2024-11-16'),
('Ingeniero Eléctrico', 13, 10, 24, 7, 2, '2024-10-28', '2024-11-21'),
('Ejecutivo de Cuenta', 7, 21, 22, 30, 3, '2024-10-17', '2024-11-15'),
('Enfermero', 3, 22, 26, 18, 1, '2024-10-19', '2024-11-16'),
('Médico General', 6, 5, 15, 12, 3, '2024-10-24', '2024-11-12'),
('Ingeniero Civil', 5, 9, 28, 13, 2, '2024-10-23', '2024-11-13'),
('Arquitecto', 11, 24, 8, 16, 2, '2024-10-21', '2024-11-18');

INSERT INTO Titulos (nombre, descripción) VALUES
('Médico', 'Título otorgado a profesionales en diagnóstico y tratamiento de la salud'),
('Ingeniero en Sistemas', 'Título otorgado a profesionales especializados en conocimientos de diseño y optimización de sistemas'),
('Abogado', 'Título otorgado a especialistas en leyes y asesoría legal'),
('Bachiller', 'Título otorgado a personas que culminaron la educación media'),
('Tecnico en administración de sistemas', 'Título otorgado a personas que culminaron un tecnico en sistemas'),
('Tecnico auxiliar contable', 'Título otorgado a personas que especializada en brindar apoyo contable en una organización'),
('Tecnologo en diseño multimedia', 'Título otorgado a personas que culminarón un tecnologo en diseño y creación de contenido'),
('Maestria Docencia universitaria', 'Título otorgado a magister con habilidades pedagógicas para educación superior'),
('Especialización en base de datos', 'Título otorgado a especialistas en el desarrollo y manejo de la base de datos');


--TRUNCATE TABLE Titulos RESTART IDENTITY CASCADE;

SELECT *
FROM Titulos

INSERT INTO Profesiones (nombre, descripción) VALUES
('Médicina', 'Estudio y tratamiento de enfermedades y cuidados de la salud humana.'),
('Ingeniería Civil', 'Diseño, construcción y mantenimiento de infraestructuras como puentes y edificios.'),
('Derecho', 'Estudio de leyes y normas para regular la conducta y resolver conflictos.'),
('Contaduría', 'Registro y análisis de las finanzas de una organización, asegurando su estabilidad.'),
('Docencia', 'Enseñanza de diversas disciplinas académicas, formando a futuros profesionales.'),
('Ingeniería de Sistemas', 'Diseño y gestión de sistemas informáticos y redes tecnológicas.'),
('Psicología', 'Estudio del comportamiento humano y tratamiento de problemas emocionales y mentales.'),
('Enfermería', 'Atención médica y cuidados a pacientes para su recuperación y bienestar.'),
('Administración de Empresas', 'Gestión de recursos humanos, financieros y materiales en una organización.'),
('Arquitectura', 'Diseño y construcción de espacios funcionales y estéticamente atractivos.'),
('Economía', 'Estudio de la producción, distribución y consumo de bienes y servicios.'),
('Periodismo', 'Investigación y difusión de noticias a través de medios de comunicación.'),
('Veterinaria', 'Diagnóstico y tratamiento de enfermedades en animales, promoviendo su salud.'),
('Fisioterapia', 'Prevención y rehabilitación de problemas musculares mediante ejercicios terapéuticos.'),
('Ingeniería Industrial', 'Optimización de procesos en industrias para mejorar la eficiencia y reducir costos.'),
('Farmacéutica', 'Desarrollo y distribución de medicamentos, promoviendo el bienestar de la salud.'),
('Nutricionismo', 'Estudio de la alimentación y asesoramiento en dietas saludables y equilibradas.'),
('Trabajo Social', 'Intervención para mejorar la calidad de vida de personas y comunidades vulnerables.'),
('Gastronomía', 'Arte y ciencia de preparar alimentos, creando experiencias culinarias únicas.'),
('Diseño Gráfico', 'Creación de proyectos visuales usando imágenes, tipografía y colores en medios digitales.');

INSERT INTO Profesiones (nombre) VALUES
-- Técnicos
('Técnico en Mecánica Automotriz'),
('Técnico en Electricidad Industrial'),
('Técnico en Redes y Telecomunicaciones'),
('Técnico en Cocina y Gastronomía'),
('Técnico en Diseño Gráfico Digital'),

-- Tecnólogos
('Tecnólogo en Gestión Administrativa'),
('Tecnólogo en Análisis de Sistemas'),
('Tecnólogo en Gestión Ambiental'),
('Tecnólogo en Producción Agropecuaria'),
('Tecnólogo en Construcción de Obras Civiles'),

-- Posgrados
('Maestría en Administración de Empresas'),
('Maestría en Derecho'),
('Maestría en Ingeniería Industrial'),
('Maestría en Ciencias de la Computación'),
('Doctorado en Ciencias Sociales'),
('Doctorado en Física Aplicada');

INSERT INTO Profesiones (nombre) VALUES
('Técnico en administración de sistemas'),
('Técnico en auxiliar contable'),
('Tecnólogo en diseño multimedia'),
('Maestria en docencia'),
('Especialización en bases de datos'),
('Ciencias sociales'),
('Administración de empresas');

INSERT INTO EstadosDeEstudios (nombre) VALUES
('Culminado'),
('En curso'),
('Abandonado');

INSERT INTO TiposDeInstituciones (idTipoInstitución, nombre) VALUES
(1, 'Universidad'),
(2, 'Colegio'),
(3, 'Instituto Técnico');

INSERT INTO Instituciones (nombre, idTipoInstitución) VALUES
-- Universidades
('Universidad de los Andes', 1),
('Universidad Nacional de Colombia', 1),
('Pontificia Universidad Javeriana', 1),
('Universidad Externado de Colombia', 1),
('Universidad del Rosario', 1),
('Universidad de Antioquia', 1),
('Universidad del Valle', 1),
('Universidad EAFIT', 1),
('Universidad Industrial de Santander', 1),

-- Colegios
('Colegio Gimnasio Moderno', 2),
('Colegio Nueva Granada', 2),
('Colegio San Carlos', 2),
('Colegio Andino - Deutsche Schule', 2),
('Colegio Anglo Colombiano', 2),
('Colegio Colombo Británico', 2),
('Colegio Montessori', 2),
('Colegio Nueva York', 2),
('Colegio Los Nogales', 2),

-- Institutos Técnicos
('SENA - Servicio Nacional de Aprendizaje', 3),
('Instituto Técnico Central', 3),
('Instituto Técnico Industrial Piloto', 3),
('Corporación Unificada Nacional de Educación Superior (CUN)', 3),
('Instituto Técnico de Capacitación Los Libertadores', 3);

SELECT *
FROM Instituciones

SELECT *
FROM Ciudades

INSERT INTO AreasDeEstudio (nombre) VALUES
('Ciencias Sociales'),
('Ciencias de la Salud'),
('Ingeniería'),
('Ciencias Naturales'),
('Matemáticas y Estadística'),
('Arte y Diseño'),
('Humanidades'),
('Ciencias Económicas y Empresariales'),
('Educación'),
('Derecho y Justicia'),
('Comunicación y Medios'),
('Tecnologías de la Información'),
('Ciencias Ambientales'),
('Turismo y Gastronomía'),
('Agronomía y Ciencias Agropecuarias');

SELECT *
FROM AreasDeEstudio

--INSERTAR MÁS CANDIDATOS

INSERT INTO Candidatos (numeroIdentificación, nombre, apellido, fechaNacimiento, contraseña, direccionResidencia, correo, sexo, idTipoIdentificación, idNivelEstudio, idMembresia, idEstadoPerfil) VALUES
    (1102345678, 'Pedro', 'Suárez', '1988-01-15', 'pass2425', 'Calle 100 #25-45', 'pedro.suarez@email.com', 'M', 2, 2, 1, 1),
    (1113456789, 'Daniela', 'Moreno', '1996-04-18', 'pass2627', 'Carrera 50 #16-55', 'daniela.moreno@email.com', 'F', 1, 1, 2, 2),
    (1124567890, 'Javier', 'Mejía', '1993-09-20', 'pass2829', 'Avenida 33 #20-15', 'javier.mejia@email.com', 'M', 4, 3, 1, 1),
    (1135678901, 'Liliana', 'Vargas', '1986-10-05', 'pass3031', 'Calle 80 #15-20', 'liliana.vargas@email.com', 'F', 2, 1, NULL, 2),
    (1146789012, 'Roberto', 'Hernández', '1991-02-12', 'pass3233', 'Carrera 22 #14-40', 'roberto.hernandez@email.com', 'M', 4, 3, NULL, 1),
    (1157890123, 'Carolina', 'Mendoza', '1989-07-23', 'pass3435', 'Calle 45 #50-70', 'carolina.mendoza@email.com', 'F', 2, 2, 2, 2),
    (1168901234, 'Diego', 'Jiménez', '1994-11-13', 'pass3637', 'Avenida 50 #10-30', 'diego.jimenez@email.com', 'M', 1, NULL, 1, 1),
    (1179012345, 'Marcela', 'Pardo', '1990-05-28', 'pass3839', 'Carrera 19 #31-11', 'marcela.pardo@email.com', 'F', 3, 1, NULL, 2),
    (1180123456, 'Ricardo', 'García', '1987-08-09', 'pass4041', 'Calle 60 #30-20', 'ricardo.garcia@email.com', 'M', 4, 2, 1, 1),
    (1191234567, 'Paola', 'Castillo', '1992-12-15', 'pass4243', 'Avenida 25 #35-50', 'paola.castillo@email.com', 'F', 1, 3, 2, 2);

INSERT INTO Estudios (idEstudio, fechaInicio, fechaFinalización, idInstitución, idTitulo, idEstadoEstudio, idNivelEstudio, idCiudad, idAreaEstudio) VALUES
(1, '2015-01-10', '2020-10-15', 1, 1, 1, 2, 1, 2),
(2, '2016-02-20', '2022-02-20', 2, 2, 1, 2, 1, 3),
(3, '2018-03-15', '2023-02-15', 3, 3, 1, 2, 1, 10),
(4, '2014-09-05', '2015-10-05', 19, 5, 1, 2, 3, 12),
(5, '2019-08-12', '2020-08-13', 21, 6, 1, 2, 5, 8),
(6, '2012-07-01', '2014-07-01', 19, 7, 1, 2, 6, 6),
(7, '2017-10-17', '2022-10-17', 4, 8, 	1, 3, 1, 9),
(8, '2019-01-25', '2023-01-25', 5, 9, 	1, 3, 1, 12),
(9, '2020-06-15',  NULL, 		6, NULL, 2, 3, 2, 10),
(10, '2021-02-20', NULL, 		7, NULL, 2, 3, 3, 3),
(11, '2022-08-25', NULL, 		8, NULL, 2, 3, 2, 1),
(12, '2023-10-20', NULL, 		9, NULL, 2, 3, 7, 8),
(13, '2017-05-01', '2023-05-01', 10, 4, 1, 1, 1, 9),
(14, '2014-10-20', '2020-10-20', 11, 4, 1, 1, 1, 9),
(15, '2015-03-15', '2021-11-14', 14, 4, 1, 1, 10, 9),
(16, '2012-09-05', '2018-11-05', 15, 4, 1, 1, 1, 9),
(17, '2017-04-12', '2023-11-10', 12, 4, 1, 1, 10, 9);


INSERT INTO PerfilesLaborales (descripciÓn, añosExperiencia, movilidadLaboral, salarioAlqueAspira) VALUES
('Médico graduado, con experiencia en atención de urgencias, orientado al cuidado del paciente', 4, 'viaje a otra ciudad', 7),
('Ingeniero de sistemas con experiencia en desarrollo de software y bases de datos.', 2, 'viaje a otra ciudad', 11),
('Abogado con experiencia en derecho civil y comercial y asesoría jurídica.', 5, 'mudanza', 6),
('Técnico en administración de sistemas con habilidades en soporte técnico y gestión de redes.', 6, null, 4),
('Técnico auxiliar contable con experiencia en registros financieros y conciliación de cuentas.', 4, 'mudanza', 4),
('Tecnólogo en diseño multimedia con experiencia en edición, animación y diseño gráfico digital', 8, 'viaje a otra ciudad', 5),
('Maestría en docencia, especializado en técnicas pedagógicas y diseño de contenidos educativos.', 7, 'mudanza', 10),
('Especialización en bases de datos, experto en diseño y optimización de sistemas de datos.', 5, 'mudanza', 4),
('Estudiante de derecho con conocimientos en derecho civil, penal y comercial, orientado a la defensa.', 0, null, 4),
('Estudiante de Ingenieria industrial con experiencia en optimización de procesos y gestión', 0, null, 4),
('Estudiantes de ciencias sociales, enfocado en investigación y análisis de fenómenos sociales.', 0, null, 4),
('Estudiante de administración con experiencia en gestión de proyectos y optimización organizacional.', 0, null, 6),
('Bachiller con experiencia en atención al cliente en tiendas y manejo de caja registradora.', 1, null, 3),
('Bachiller con experiencia en mensajería, conocimiento en rutas de la ciudad y gestión de entregas.', 3, null, 3),
('Bachiller con experiencia como operario en línea de producción, manejo de control de calidad.', 4, null, 3),
('Bachiller con experiencia como auxiliar administrativo, habilidades en recepción y atención.', 2, null, 3),
('Bachiller con de experiencia en ventas y promoción de productos y orientación al cliente.', 1, null, 2),
('Operario de almacén con experiencia en recepción, almacenamiento y distribución de mercancías.', 4, 'mudanza', 3),
('Conductor con experiencia en transporte, manejo de rutas, con enfoque en seguridad vial', 5, 'viaje a otra ciudad', 2),
('Asistente de limpieza con experiencia en mantenimiento de instalaciones de espacios laborales.', 3, 'mudanza', 3);

INSERT INTO HojasDeVida (idEstudio, idCandidato, idPerfilLaboral, idProfesion) VALUES
(1, 1, 1, 1),
(2, 4, 2, 6),
(3, 9, 3, 3),
(4, 11, 4, 57),
(5, 16, 5, 58),
(6, 19, 6, 59),
(7, 2, 7, 60),
(8, 6, 8, 61),
(9, 10, 9, 3),
(10, 13, 10, 15),
(11, 15, 11, 62),
(12, 20, 12, 63),
(13, 3, 13, null),
(14, 7, 14, null),
(15, 12, 15, null),
(16, 14, 16, null),
(17, 18, 17, null),
(null, 5, 18, null),
(null, 8, 19, null),
(null, 17, 20, null);

INSERT INTO Postulaciones (fechaPostulación, idOfertaLaboral, idCandidato) VALUES
('2024-10-28', 1, 16),
('2024-11-10', 2, 4),
('2024-10-27', 3, 4),
('2024-10-27', 4, 16),
('2024-10-19', 9, 20),
('2024-11-11', 14, 5),
('2024-10-29', 18, 1);

INSERT INTO EstadosPostulación (idEstadoPostulacion, nombre) VALUES
(1, 'Fecha de la publicación'),
(2, 'Fecha de la postulación'),
(3, 'Fecha visto por la empresa'),
(4, 'Fecha proceso analisis'),
(5, 'Fecha de publicación de resultados');

INSERT INTO ProcesosCandidato (fechaEstablecida, idOfertaLaboral, idCandidato, idEstadoPostulacion) VALUES
('2024-10-22', 1, 16, 1),
('2024-10-28', 1, 16, 2),
('2024-11-18', 1, 16, 3),
('2024-11-19', 1, 16, 4),
('2024-11-20', 1, 16, 5),
('2024-10-28', 2, 4, 1),
('2024-11-10', 2, 4, 2),
('2024-11-25', 2, 4, 3),
('2024-11-26', 2, 4, 4),
('2024-11-27', 2, 4, 5),
('2024-10-19', 3, 4, 1),
('2024-10-27', 3, 4, 2),
('2024-11-18', 3, 4, 3),
('2024-11-19', 3, 4, 4),
('2024-11-20', 3, 4, 5),
('2024-10-26', 4, 16, 1),
('2024-10-27', 4, 16, 2),
('2024-11-24', 4, 16, 3),
('2024-11-25', 4, 16, 4),
('2024-11-26', 4, 16, 5),
('2024-10-18', 9, 20, 1),
('2024-10-19', 9, 20, 2),
('2024-11-14', 9, 20, 3),
('2024-11-15', 9, 20, 4),
('2024-11-16', 9, 20, 5),
('2024-10-30', 14, 5, 1),
('2024-11-11', 14, 5, 2),
('2024-11-17', 14, 5, 3),
('2024-11-18', 14, 5, 4),
('2024-11-19', 14, 5, 5),
('2024-10-24', 18, 1, 1),
('2024-10-29', 18, 1, 2),
('2024-11-13', 18, 1, 3);

INSERT INTO ProfesionesEnOfertasLaborales (idProfesion, idOfertaLaboral) VALUES
(1, 18), -- Médico General -> Oferta relacionada con Medicina
(2, 19), -- Ingeniero Civil -> Oferta relacionada con Ingeniería Civil
(4, 4),  -- Contador Público -> Oferta relacionada con Contaduría
(58, 4),
(58, 1),
(6, 2),
(63, 9),
(5, 5),  -- Gerente de Ventas -> Oferta relacionada con Docencia
(6, 3),  -- Ingeniero de Sistemas -> Oferta relacionada con Ingeniería de Sistemas
(7, 11), -- Psicólogo -> Oferta relacionada con Asistente de Marketing
(8, 17), -- Enfermero -> Oferta relacionada con Enfermería
(9, 8),  -- Consultor de Negocios -> Oferta relacionada con Administración de Empresas
(10, 20), -- Arquitecto -> Oferta relacionada con Arquitectura
(11, 1), -- Analista Financiero -> Oferta relacionada con Economía
(12, 16), -- Ejecutivo de Cuenta -> Oferta relacionada con Periodismo
(15, 7), -- Técnico en Mantenimiento -> Oferta relacionada con Ingeniería Industrial
(20, 12); -- Diseñador Gráfico -> Oferta relacionada con Diseño Gráfico

INSERT INTO TiposDeTelefono (idTipoTelefono, nombre) VALUES
(1, 'Fijo'),
(2, 'Movil');


INSERT INTO Telefonos (numeros, idTipoTelefono) VALUES
('3001234567', 2),
('3102345678', 2),
('3203456789', 2),
('3214567890', 2),
('3225678901', 2),
('3136789012', 2),
('3147890123', 2),
('3158901234', 2),
('3169012345', 2),
('3170123456', 2),
('3181234567', 2),
('3192345678', 2),
('3001112233', 2),
('3102223344', 2),
('3203334455', 2),
('3214445566', 2),
('3225556677', 2),
('3136667788', 2),
('3147778899', 2),
('3158889900', 2),
('6069012345', 1),
('6070123456', 1),
('6081234567', 1),
('6092345678', 1),
('6103456789', 1);

INSERT INTO telefonosDelCandidato (idCandidato, idTelefono) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(1, 21),
(2, 22),
(3, 23),
(4, 24),
(5, 25);

INSERT INTO Sectores (nombre) VALUES
('Agropecuario'),
('Alimentos'),
('Asegurador'),
('Bebidas y tabaco'),
('Comercio al por menor - retail'),
('Construcción'),
('Consultorías / Asesorias'),
('Consumo masivo'),
('Cuero y calzado'),
('Editorial e impresión'),
('Educativo'),
('Energetico'),
('Entretenimiento'),
('Estatal y relacionados'),
('Financiero'),
('Funerarias'),
('Logistica'),
('Manufactura'),
('Medios'),
('Mineria, hierro, acero y otros materiales'),
('Naval'),
('Organizaciones No Gubernamentales'),
('Otros'),
('Plastico y caucho'),
('Productos de vidrio'),
('Publicidad y mercadeo'),
('Pulpa, papel y carton'),
('Quimicos'),
('Salud'),
('Seguridad informatica'),
('Servicios'),
('Tecnología'),
('Telecomunicaciones'),
('Textiles, prendas de vestir y calsado'),
('Transporte'),
('Vehiculos y partes');

INSERT INTO SectoresPorEmpresa (idSector, idEmpresa) VALUES
(15, 1), -- Financiero - BANCO MUNDO MUJER
(15, 2), -- Financiero - BANCO POPULAR
(15, 3), -- Financiero - BANCO W S.A.
(15, 4), -- Financiero - BANCOLDEX
(4, 5),  -- Bebidas y tabaco - BAVARIA S.A.
(29, 6), -- Salud - BAXTER
(7, 7),  -- Consultorías / Asesorías - BDO AUDIT S.A.
(32, 8), -- Tecnología - BIZAGI LATAM S.A.S
(7, 9),  -- Consultorías / Asesorías - BUREAU VERITAS
(7, 10), -- Consultorías / Asesorías - C & M CONSULTORES S.A.S.
(29, 11), -- Salud - CAFAM
(19, 12), -- Medios - CARACOL
(8, 13),  -- Consumo masivo - CASALUKER
(17, 14), -- Logística - ALMAVIVA
(8, 15),  -- Consumo masivo - ALPINA
(15, 16), -- Financiero - ALPOPULAR S.A.
(8, 17),  -- Consumo masivo - ALSEA
(8, 18),  -- Consumo masivo - ARTURO CALLE
(34, 18), --Arturo calle
(15, 19), -- Financiero - AUX COLPATRIA
(26, 20), -- Publicidad y mercadeo - AXON B2B MARKETING
(15, 21), -- Financiero - BANCO CONFIARTE S.A.
(15, 22), -- Financiero - BANCO DE BOGOTA
(15, 23), -- Financiero - BANCO DE LAS MICROFINANZAS BANCAMIA S.A
(15, 24), -- Financiero - BANCO DE OCCIDENTE
(15, 25); -- Financiero - BANCO FINANDINA S.A.C.


INSERT INTO Noticias (titulo, descripción, cuerpo, fechaPublicación) VALUES
('Aprende a ajustar tu perfil profesional y postúlate a las ofertas más destacadas', 
'En ocasiones más es menos y cuando se trata de buscar trabajo, esta regla aplica a la perfección.', 
'En elempleo.com, las oportunidades de trabajo no se detienen. En esta ocasión, hemos seleccionado para ti las vacantes con mayor demanda en las principales ciudades de Colombia, dirigidas a quienes están en la búsqueda de un nuevo empleo. Ya sea que busques un cargo operativo, técnico o profesional, aquí encontrarás una oferta adaptada a tus necesidades y aspiraciones.', 
'2024-11-15'), --vinculado a ofertas laborales

('Desmitificando la IA en Recursos Humanos: el eje central del HR Technology Summit 2024',
'Uno de los objetivos principales del HR Technology Summit 2024 es confrontar y deshacer los mitos comunesen torno a la inteligencia artificial en el trabajo.', 
'No te pierdas la oportunidad de participar en el HR TechnologySummit 2024, el evento gratuito y global que marcará un antes y un después en el ámbito de recursos humanos. Para inscribirte, visita el sitio web oficial del evento en alianza con elempleo Talento y asegura tu lugar en esta experiencia de aprendizaje y networking única.', 
'2024-11-15'), -- Mundo Empresarial

('Consejos de vestimenta para entrevistas de trabajo: guía para mujeres profesionales',
'Cómo impactar con una imagen profesional y segura en tu próxima entrevista laboral.',
'En el mundo competitivo de las entrevistas de trabajo, cada detalle cuenta, y la manera en que te presentas puede influir enormemente en la impresión que causas en los reclutadores y jefes. Es por eso que es fundamental prestar atención a tu apariencia y vestimenta para asegurar una presentación impecable y profesional. Para las mujeres aquí hay algunos consejos clave que te ayudarán a proyectar una imagen de confianza y profesionalismo:1. Higiene y aspecto personal, 2. Maquillaje y peinado', 
'14-11-2024'), --Consejos profesionales
 
('Así puedes tener un entorno laboral exitoso y lejos del estrés', 
'Una de cada ocho personas en el mundo padece algún trastorno mental, según la OMS.', 
'La salud mental ha emergido como una preocupación central en el mundo laboral en los últimos años, especialmente a raíz de la pandemia de COVID-19, que exacerbó una crisis ya existente en este campo. Según la Organización Mundial de la Salud (OMS), una de cada ocho personas en el mundo padece algún trastorno mental, una cifra alarmante que evidencia la necesidad de abordar este problema de manera urgente.', 
'2024-09-10'), --Investigación Laboral

('Estas son las habilidades requeridas para ocupar cargos operativos', 
'La contratación masiva sigue en aumento y hoy conocerás una gran variedad de ofertas en toda Colombia.', 
'Ocupar un rol operativo en una compañía pequeña, mediana o grande requiere de habilidades y competencias específicas que te permitirán desarrollar correctamente cada función, considerando que es una de las áreas más importantes y con mayor esfuerzo físico. ¿Qué habilidades son indispensables? Proactividad, Comunicación, Capacidad para trabajar en equipo, Atención al detalle', 
'2024-07-17'), --Tendencias Laborales

('Claves para mejorar la concentración en el trabajo y ser más productivo', 
'Mantenerse concentrado al 100 por ciento en un entorno laboral no es una tarea fácil, por eso hoy te compartiremos algunos “tips” que seguramente van a mejorar tu rendimiento profesional.', 
'Empecemos por aclarar que la concentración es la capacidad de enfocar la atención en una tarea específica, evitando distracciones y manteniendo la mente centrada en un objetivo concreto. Dicha habilidad es fundamental para llevar a cabo tareas complejas, resolver problemas, tomar decisiones importantes y alcanzar ciertas metas con éxito. ', 
'2024-11-11'), --Consejos profesionales

('Conoce la importancia de implementar el salario emocional y las dos estrategias que se deben usar', 
'La mayoría de las empresas no le están apostando al salario emocional y esto podría incrementar la deserción laboral.', 
'El salario emocional es conocido en el mundo empresarial como la mayor retribución no monetaria para un trabajador, en donde no solo prima el estado anímico en el que una persona desempeña sus funciones, sino también, el ambiente laboral en el que se desenvuelve, los beneficios que le ofrece la compañía por prestar sus servicios, la intensidad horaria, las zonas o espacios de esparcimiento que se le ofrece al trabajador, el equipo de trabajo, la flexibilidad laboral, entre otras cosas.', 
'2024-11-14'), --Mundo empresarial

('Siete aplicaciones de Inteligencia Artificial están revolucionando la operación de las empresas', 
'Los empleados del área de marketing, contabilidad, finanzas y recursos humanos o personal, son lo que mejor están utilizando la IA en su trabajo.',
'La Inteligencia Artificial (IA) se convirtió en el principal aliado y recurso de las organizaciones, permitiendo desarrollar procesos más competitivos y generando mayor productividad gracias a la automatización de tareas repetitivas. Esto facilita el análisis eficiente de los datos para tomar decisiones estratégicas al contar con modelos predictivos avanzados.', 
'20024-10-20'), --Investigación laboral

('Conoce más sobre el “Borderless talent”, sus ventajas y desventajas', 
'Este nuevo sistema es el encargado de potencializar la actual modalidad de trabajo.', 
'Con la llegada de la pandemia muchas empresas se vieron obligadas a cambiar su modalidad de trabajo, con el fin de priorizar la salud y el bienestar de sus trabajadores, porque el solo hecho de tener que desplazarse hasta la oficina y permanecer allí por ocho horas, aumentaría la posibilidad de un contagio. El trabajo remoto se posicionó como la mejor alternativa para los colombianos, lo cual también les permite dedicar tiempo a su familia.', 
'2024-07-09'), --Tendencias Laborales

('Aprende a resumir tu hoja de vida en una entrevista laboral', 
'Tener una amplia experiencia laboral no siempre es el mayor aliado a la hora de encontrar empleo, hay ciertos consejos que debes aplicar en tu próxima entrevista.', 
'Al iniciar la búsqueda de empleo se espera que los resultados sean inmediatos y con una respuesta positiva, sin considerar que hay que tener una hoja de vida correctamente estructurada y con datos relevantes para destacar entre los demás candidatos.', 
'2024-11-09'),  --Consejos profesionales

('Elempleo Talento: transforma tu gestión de RR. HH. con la automatización inteligente', 
'Uno de los principales beneficios de la automatización de esta área es la reducción de errores.', 
'Cuando se habla de la automatización de recursos humanos, se están refiriendo a la implementación de herramientas tecnológicas que permiten simplificar, agilizar y optimizar los procesos operativos relacionados con la gestión del personal en una empresa. Desde el reclutamiento y la selección de nuevos talentos, hasta la administración de la nómina y la gestión del desempeño.', 
'2024-09-16'), --Mundo empresarial

('Estas serían las principales razones para que las mujeres no participen en la industria Tech',
'Cinco de cada 10 mujeres no se capacitan en temas Tech por dificultades económicas, falta de tiempo y desconfianza en sí mismas.', 
'En un reciente reporte de la Edtech, se dio a conocer la opinión de las mujeres del país sobre estudiar tecnología. Teniendo en cuenta que aún se sienten un poco inseguras para adquirir este tipo de conocimientos, por ser una de las profesiones que más las seducen y qué mayor beneficios les generaría al adquirir estas skills que, según los reportes del mercado laboral, son las que más están demandando las empresas y, adicional, es la competencia STEM mejor pagada o remunerada en el momento. ', 
'2024-04-12'), --Investigación Laboral

('¿Cuánto debe trabajar un colombiano para recibir el salario de Mbappé?', 
'Elempleo.com realizó un análisis en pesos sobre el monto exacto que podría estar recibiendo este jugador y cuánto debería trabajar un colombiano para ganar dicho salario.', 
'En los últimos días, se dio a conocer una noticia que tiene conmocionado al mundo del fútbol, porque su protagonista es el reconocido jugador Kylian Mbappé, un delantero que hacía parte del club de fútbol Paris Saint – Germain y que a partir del 30 de junio de 2024 dejará este equipo para unirse al Real Madrid.', 
'2024-06-07'),  --Tendencias Laborales

('Que no te pase: así puedes evitar el aumento de accidentes laborales en Colombia', 
'Según el reporte del Observatorio de Seguridad y Salud en el Trabajo del Consejo Colombiano de Seguridad, los accidentes laborales experimentaron un incremento en el primer trimestre de 2023 en comparación con el mismo período del año anterior. Durante este lapso, se registraron 136,299 casos, representando una tasa trimestral de 1.17 accidentes por cada 100 trabajadores.', 
'En cuanto a las cifras por regiones, Bogotá lideró la cantidad de eventos reportados, con 34,647 accidentes de trabajo, reflejando un aumento del 3.1%. Por su parte, Antioquia reportó 29,871 casos, lo que representa un significativo incremento del 25.4%. Contrariamente, el número de fallecimientos disminuyó en un 20.9% durante el primer trimestre de 2023 en comparación con el mismo período de 2022 y un 41.2% en contraste con 2021.', 
'2024-01-30'), --Consejos Laborales

('Esta es la nueva herramienta gratuita para encontrar candidatos en la plataforma elempleo.com', 
'Un nuevo servicio está disponible para las empresas que deseen publicar sus ofertas de empleo sin costo.', 
'En un esfuerzo por conectar a más empresas con el talento más calificado, elempleo ha lanzado un nuevo servicio que permitirá a las empresas publicar vacantes de forma gratuita y acceder a una amplia base de candidatos en busca trabajo. Con este nuevo servicio Freemium, las compañías podrán publicar sus vacantes sin costo, obteniendo acceso a una vasta base de datos de más de siete millones de candidatos registrados en la plataforma.', 
'2024-10-09'), --Mundo empresarial

('Ciudades con mejor calidad de vida en Colombia', 
'Ahora es posible disfrutar de buenos beneficios en Colombia y solo basta viajar un par de kilómetros para comprobarlo.', 
'Hablar de calidad de vida suele asociarse a un cambio de país o de rutinas que no están generando un aporte significativo en la vida de cada persona, entre otros aspectos. Sin embargo, poco se habla de los beneficios que pueden tener otras ciudades de Colombia para las familias o también, para iniciar esa etapa de la independencia. Con lo anterior, hay que tener en cuenta el empleo, la cultura, la variedad musical, la gastronomía y las diversas festividades de cada región.', 
'2024-11-15'); --Investigación Laboral


INSERT INTO ConsejosLaborales (idConsejoLaboral) VALUES
(3),
(6),
(10),
(14);

INSERT INTO NoticiasMundoEmpresarial (idMundoEmpresarial) VALUES
(2),
(7),
(11),
(15);

INSERT INTO InvestigacionesLaborales (idInvestigacionLaboral) VALUES
(4),
(8),
(12),
(16);


INSERT INTO TendenciasLaborales (idTendenciaLaboral) VALUES
(1),
(5),
(9),
(13);

INSERT INTO ComentariosNoticias (idCandidato, idNoticia) VALUES
(1,1),
(2,3),
(3,6),
(4,4),
(5,9),
(6,11),
(7,12),
(8,15),
(9,12),
(10,6);

INSERT INTO NoticiasDeOfertasLaborales(idOfertaLaboral, idNoticia) VALUES
(2, 1),
(3, 1),
(9, 1),
(15, 1);


