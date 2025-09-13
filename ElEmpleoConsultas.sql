-- ⋆˚࿔ CONSULTAS 𝜗𝜚˚⋆ --------------------------------------------------------------------------------------------

--ദ്ദി ˉ͈̀꒳ˉ͈́ )✧ -----------------------------------------------------------------------------------------------------

--1. ¿Cuál es el nombre y el id de los candidatos que tienen un nivel de estudio profesional-técnico-tecnólogo? 
--El resultado debe ordenarse por el id de los candidatos. (subconsulta)

SELECT nombre,
	idCandidato
FROM Candidatos
WHERE idNivelEstudio = (SELECT idNivelEstudio
						FROM NivelDeEstudios
						WHERE nombre = 'profesional-técnico-tecnólogo')

SELECT *
FROM NivelDeEstudios

--2. ¿Cuál es el nombre de los candidatos que tienen un estudio culminado? (Combinación)

SELECT Candidatos.nombre
FROM Candidatos
INNER JOIN HojasDeVida ON Candidatos.idCandidato = HojasDeVida.idCandidato
INNER JOIN Estudios ON HojasDeVida.idEstudio = Estudios.idEstudio
INNER JOIN EstadosDeEstudios ON Estudios.idEstadoEstudio = EstadosDeEstudios.idEstadoEstudio
WHERE EstadosDeEstudios.nombre = 'Culminado'

SELECT *
FROM HojasDeVida

--3. ¿Cuál es la cantidad de ofertas laborales a las que se ha postulado cada candidato? Se debe mostrar el 
--nombre del candidato y el resultado debe ordenarse por el candidato que más postulaciones tiene. (Agrupamiento)

--Sin vista

SELECT CandidatosPorOfertas.CantidadOfertasLaborales,
	Candidatos.nombre
FROM (SELECT COUNT(idOfertaLaboral) AS CantidadOfertasLaborales,
			idCandidato AS identificadorCandidato
	  FROM postulaciones
	  GROUP BY idCandidato) AS CandidatosPorOfertas
INNER JOIN Candidatos ON CandidatosPorOfertas.identificadorCandidato = Candidatos.idCandidato
ORDER BY CandidatosPorOfertas.CantidadOfertasLaborales DESC

--4. ¿Cuál es la edad, en años, y el nombre de los candidatos o usuarios que realizaron sus estudios en Bogotá? 
--(función escalar) (con el extract)

SELECT EXTRACT(YEAR FROM AGE(fechaNacimiento)) AS Edad,
	   nombre
FROM Candidatos
WHERE idCandidato IN (SELECT idCandidato
					 FROM HojasDeVida
					 WHERE idEstudio IN (SELECT idEstudio
					 					FROM Estudios
										WHERE idCiudad = (SELECT idCiudad
														  FROM Ciudades
														  WHERE nombre = 'Bogotá')))


--5. ¿Cuál es la pagina web de la empresa ARTURO CALLE? (Filtro simple)

SELECT pagina_web
FROM Empresas
WHERE nombre = 'ARTURO CALLE'

--6. ¿Cuál es el candidato que más comentarios a dejado en la sección de noticias de la plataforma ElEmpleo? 
--(función de agregación)

--Sin vista

SELECT CantidadComentariosPorCandidato.idCandidato,
	   Candidatos.nombre
FROM (SELECT COUNT(idCandidato) AS CantidadComentariosCandidato,
			idCandidato
	  FROM ComentariosNoticias
	  GROUP BY idCandidato) AS CantidadComentariosPorCandidato
INNER JOIN Candidatos ON CantidadComentariosPorCandidato.idCandidato = Candidatos.idCandidato
WHERE CantidadComentariosCandidato = (SELECT MAX(CantidadComentariosCandidato)
									   FROM (SELECT COUNT(idCandidato) AS CantidadComentariosCandidato,
													idCandidato
	  										 FROM ComentariosNoticias
	  										 GROUP BY idCandidato))



--7. ¿Cuál es el id del candidato, el nombre de la membresia que tiene y la cantidad de candidatos que 
--hay por cada membresía? (ventana)

SELECT Candidatos.idCandidato,
    Membresias.nombre,
    COUNT(Candidatos.idMembresia) OVER(PARTITION BY Candidatos.idMembresia) AS CantidadPorMembresia
FROM Candidatos
INNER JOIN Membresias ON Candidatos.idMembresia = Membresias.idMembresia

--8. ¿Cuál es, el nombre de cada empresa y la cantidad de sectores que tiene cada empresa? (ventana).

SELECT Empresas.nombre,
	COUNT (Sectores.idSector) OVER(PARTITION BY Empresas.idEmpresa) AS CantidadSectoresPorEmpresa
FROM Empresas
INNER JOIN SectoresPorEmpresa ON Empresas.idEmpresa = SectoresPorEmpresa.idEmpresa
INNER JOIN Sectores ON SectoresPorEmpresa.idSector = Sectores.idSector

--9. ¿Cuáles son los candidatos que son de género femenino y tienen más de 2 años de experiencia laboral? (filtro compuesto)

SELECT idCandidato
FROM Candidatos
WHERE Sexo = 'F' AND idCandidato IN (SELECT idCandidato
								   FROM HojasDeVida
								   WHERE idPerfilLaboral IN (SELECT idPerfilLaboral
								   							 FROM PerfilesLaborales
															 WHERE añosExperiencia = 2))


--10. ¿Cuál es el nombre de la empresa que ofrece una oferta laboral en el área jurídica y los nombres de 
--los candidatos que se postularon a una oferta en esa misma área? (Conjuntos)

SELECT Empresas.nombre
FROM Empresas
INNER JOIN OfertasLaborales ON Empresas.idEmpresa = OfertasLaborales.idEmpresa
INNER JOIN AreasDeTrabajo ON OfertasLaborales.idAreaTrabajo = AreasDeTrabajo.idAreaDeTrabajo
WHERE AreasDeTrabajo.nombre = 'Jurídica'
UNION
SELECT Candidatos.nombre
FROM Candidatos
INNER JOIN Postulaciones ON Candidatos.idCandidato = Postulaciones.idCandidato
INNER JOIN OfertasLaborales ON OfertasLaborales.idOfertaLaboral = Postulaciones.idOfertaLaboral
INNER JOIN AreasDeTrabajo ON OfertasLaborales.idAreaTrabajo = AreasDeTrabajo.idAreaDeTrabajo
WHERE AreasDeTrabajo.nombre = 'Jurídica'

--11.
--Nota importante la pregunta 11 es una vista

--12. ¿Cuál es el nombre de la profesion que más se repite en las hoja de vida de los candidatos y 
--en las ofertas laborales?

--Sin vista

SELECT Profesiones.nombre
FROM (SELECT COUNT(idProfesion) AS CantidadProfesiones,
	         idProfesion
	  FROM HojasDeVida
	  GROUP BY idProfesion) AS CantidadProfesionesGrupos
INNER JOIN Profesiones ON CantidadProfesionesGrupos.idProfesion = Profesiones.idProfesion
WHERE CantidadProfesionesGrupos.CantidadProfesiones = (SELECT MAX(CantidadProfesiones) AS cantidadProfesionesMax
														FROM (SELECT COUNT(idProfesion) AS CantidadProfesiones,
															         idProfesion
															  FROM HojasDeVida
															  GROUP BY idProfesion))

 --13. ¿Cuáles es el nombre de las empresas que inician con la letra A y pertenecen al sector textil, prendas de vestir y calsado?

 SELECT Empresas.nombre
 FROM Empresas
 INNER JOIN SectoresPorEmpresa ON Empresas.idEmpresa = SectoresPorEmpresa.idEmpresa
 INNER JOIN Sectores ON SectoresPorEmpresa.idSector = Sectores.idSector
 WHERE Empresas.nombre LIKE 'A%' AND Sectores.nombre = 'Textiles, prendas de vestir y calsado'

--14. ¿Cuál es el nombre completo con apellido de los candidatos que son del género femenino y culminaron su estudio? (CONCAT)

 SELECT CONCAT(Candidatos.nombre, ' ', Candidatos.apellido) AS nombreCompleto,
 	Candidatos.idCandidato
 FROM Candidatos
 INNER JOIN HojasDevida ON Candidatos.idCandidato = HojasDeVida.idCandidato
 INNER JOIN Estudios ON HojasDeVida.idEstudio = Estudios.idEstudio
 INNER JOIN EstadosDeEstudios ON Estudios.idEstadoEstudio = EstadosDeEstudios.idEstadoEstudio
 WHERE sexo = 'F' AND EstadosDeEstudios.nombre = 'Culminado'

--15. ¿Cuál es el título y el salario de las ofertas laborales que no requieren profesión? 

SELECT tituloPuesto,
	Salarios.monto
FROM OfertasLaborales
INNER JOIN Salarios ON OfertasLaborales.idSalario = Salarios.idSalario
WHERE idOfertaLaboral NOT IN (SELECT idOfertaLaboral
							  FROM ProfesionesEnOfertasLaborales)

--16. ¿Cuál es el nombre y el sector de la empresa que ofrece empleos con modalidad hibrido? (Extra, con combinación)

SELECT Empresas.nombre AS nombreEmpresa,
	Empresas.idEmpresa,
	Sectores.nombre AS Sector
FROM OfertasLaborales
INNER JOIN Empresas ON OfertasLaborales.idEmpresa = Empresas.idEmpresa
INNER JOIN SectoresPorEmpresa ON Empresas.idEmpresa = SectoresPorEmpresa.idEmpresa
INNER JOIN Sectores ON SectoresPorEmpresa.idSector = Sectores.idSector
INNER JOIN Modalidades ON ofertasLaborales.idModalidad = Modalidades.idModalidad
WHERE Modalidades.nombre = 'Hibrido'

--17. ¿Cuáles es el nombre de las instituciones del nivel de estudio primaria/bachiller? (extra)

SELECT nombre
FROM Instituciones
WHERE idInstitución IN (SELECT idInstitución
						FROM Estudios
						WHERE idNivelEstudio = (SELECT idNivelEstudio
												FROM NivelDeEstudios
												WHERE nombre = 'primaria/bachillerato'))

--18. ¿Cuáles son los nombres y apellidos de los candidatos que iniciaron el estudio en junio del 2020? (extra)

SELECT nombre,
	   apellido
FROM Candidatos
INNER JOIN HojasDeVida ON Candidatos.idCandidato = HojasDeVida.idCandidato
INNER JOIN Estudios ON HojasDeVida.idEstudio = Estudios.idEstudio
WHERE EXTRACT(YEAR FROM Estudios.fechaInicio) = '2020'

--19. ¿Cuál es el id, el título y la cantidad de comentarios que tiene cada noticia?

SELECT 	Noticias.idNoticia,
		Titulo,
		cantidadComentarios
FROM (SELECT idNoticia,
	   		  COUNT(idCandidato) AS cantidadComentarios
	  FROM ComentariosNoticias
	  GROUP BY idNoticia) AS cantidadComentariosPorNoticia
INNER JOIN Noticias ON cantidadComentariosPorNoticia.idNoticia = Noticias.idNoticia

--20. ¿Cuántas hojas de vida en el perfil laboral tienen movilidad laboral para viaje a otra ciudad?

SELECT COUNT(idHojaDeVida) AS CantidadHojasDeVida
FROM HojasDeVida
WHERE idPerfilLaboral IN (SELECT idPerfilLaboral
						 FROM PerfilesLaborales
						 WHERE movilidadLaboral = 'viaje a otra ciudad')
