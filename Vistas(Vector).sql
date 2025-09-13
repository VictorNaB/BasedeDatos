
--Cuales son las ofertas laborales que han publicado las empresas 
CREATE VIEW ofertas_Por_Empresa AS 
SELECT E.nombre AS nombre_empresa,
	O.tituloPuesto AS Titulo_Puesto
	FROM Empresas E INNER JOIN OfertasLaborales O ON E.idEmpresa=O.idEmpresa;

SELECT * 
FROM ofertas_Por_Empresa

--¿Cuales son los candidatos que comentaron noticias?
CREATE VIEW Usuarios_Comentaron AS 
SELECT C.nombre AS Nombre_Candidato,
	C.correo AS Correos,
	N.titulo AS Noticias_Comentada
	FROM Candidatos C INNER JOIN ComentariosNoticias S ON C.idCandidato = S.idCandidato
	INNER JOIN Noticias N
	ON S.idNoticia= N.idNoticia

SELECT * 
FROM Usuarios_Comentaron

--	¿Cuáles son los nombres y el id de los candidatos del genero masculino con nivel de estudio nulo?

CREATE VIEW Candidatos_Masculinos_Sin_Estudios AS 
SELECT idCandidato,nombre || ' ' ||apellido AS nombres,sexo
FROM Candidatos
WHERE sexo='M' AND idNivelEstudio IS NULL


SELECT * 
FROM Candidatos_Masculinos_Sin_Estudios

--Funciones
--¿ Cuales son las ofertas laborales que se encuentran activas hasta la fecha?
CREATE OR REPLACE FUNCTION Ofertas_Laborales_Activas()
RETURNS TABLE(
idOfertaLaboral INT,
tituloPuesto VARCHAR,
fechaPublicación DATE,
fechaVencimiento DATE
) AS $$
	BEGIN 
		RETURN QUERY  
		SELECT 
			O.idOfertaLaboral,
			O.tituloPuesto,
			O.fechaPublicación,
			O.fechaVencimiento
			FROM OfertasLaborales O
			WHERE O.fechavencimiento > CURRENT_DATE;
END;
$$ LANGUAGE plpgsql;

SELECT *
FROM Ofertas_Laborales_Activas();


--¿Cual es la cantidad de postulaciones que tiene cada sector? 

CREATE OR REPLACE FUNCTION Cantidad_Postulacion_Sector()
RETURNS TABLE (
	nombre VARCHAR,
	Cantidad BIGINT
) AS $$
	BEGIN
		RETURN QUERY 
		SELECT 
			C.nombre,
			COUNT(*) AS Cantidad
			from Postulaciones P
			INNER JOIN OfertasLaborales O ON P.idOfertaLaboral= O.idOfertaLaboral
			INNER JOIN Empresas E ON O.idEmpresa= E.idEmpresa 
			INNER JOIN SectoresPorEmpresa S ON E.idEmpresa = S.idEmpresa
			INNER JOIN Sectores C ON  S.idSector= C.idSector
			GROUP BY C.nombre
			ORDER BY Cantidad DESC;
END;
$$ LANGUAGE plpgsql;

SELECT *
FROM Cantidad_Postulacion_Sector()


--3 ¿Cual es el porcentaje de candidatos que no tienen estudios?


CREATE OR REPLACE FUNCTION Porcentaje_Candidatos_Sin_Estudios()
RETURNS FLOAT AS $$
	DECLARE 
	Candidatos_Sin_Estudios INT; 
	Total_Candidatos INT;
	BEGIN 
		SELECT COUNT (*) INTO Total_Candidatos
		FROM Candidatos;

		SELECT COUNT (*) INTO Candidatos_Sin_estudios
		FROM Candidatos
		WHERE idNivelEstudio IS NULL;

		IF Total_Candidatos= 0 THEN 
		RETURN 0;
		END IF;

		
		RETURN (Candidatos_Sin_Estudios::FLOAT/ Total_Candidatos)*100;

END;
$$ LANGUAGE plpgsql;

SELECT *
FROM Porcentaje_Candidatos_Sin_Estudios()
	

