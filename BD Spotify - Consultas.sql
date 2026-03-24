--LIKE

--Mostrar los datos importantes de todas las letras que estén en inglés.
-- Utilidad: Esta consulta puede servir para aquellos usuarios que prefieren las letras en ingles, 
-- denotando asi una tendencia muy codiciada en la aplicacion

SELECT Id, Letra, Autor FROM Letras WHERE Idioma LIKE 'Ingles';
+----+------------------------------------------------------------------+------------------------------------------------+
| Id | Letra                                                            | Autor                                          |
+----+------------------------------------------------------------------+------------------------------------------------+
|  3 | Instrumental                                                     | Joe Zawinul                                    |
|  4 | Watch out where the huskies go and dont you eat the yellow snow. | Frank Zappa                                    |
|  5 | Here comes the sun, and I say, its all right.                    | George Harrison                                |
|  6 | You should picking me up, insted of dragging me down.            | Anton Newcombe                                 |
|  7 | We were never getting older, we were only dancing faster.        | James Murphy                                   |
|  9 | Keep it in your back pocket for a rainy day.                     | Vulfpeck                                       |
| 10 | NULL                                                             | King Gizzard                                   |
| 11 | She said its not now or never...                                 | Kevin Parker                                   |
| 12 | Instrumental                                                     | Miles Davis                                    |
| 15 | Instrumental                                                     | Michael League                                 |
| 16 | NULL                                                             | Damon Albarn                                   |
| 18 | Work it, make it, do it, makes us...                             | Guy-Manuel de Homem-Christo                    |
| 19 | You might not be in the mood to learn what you think you know... | Anderson .Paak                                 |
| 20 | Breathing underwater, love is alive...                           | Nai Palm                                       |
| 21 | Here come old flat top, he come grooving up slowly...            | John Lennon / Paul McCartney                   |
| 22 | Instrumental                                                     | Miles Davis                                    |
| 23 | Wish I could turn you back into a stranger...                    | Kevin Parker                                   |
| 24 | Hot water running over me...                                     | King Gizzard & The Lizard Wizard               |
| 25 | NULL                                                             | Kevin Parker                                   |
| 26 | Somethings in the air, dont know what it is...                   | Thomas Bangalter / Guy-Manuel de Homem-Christo |
| 27 | Aint no secret that I love you, baby...                          | Vulfpeck                                       |
| 28 | Summer dont know me...                                           | Damon Albarn                                   |
| 29 | NULL                                                             | Damon Albarn                                   |
| 30 | This fires got me burning...                                     | Nai Palm                                       |
| 31 | Laputas in bloom again...                                        | Nai Palm                                       |
| 32 | Nobody move, theres blood on the floor...                        | Vulfpeck                                       |
| 33 | Am I in heaven? Is this forever?                                 | King Gizzard & The Lizard Wizard               |
| 34 | The waters dont run as deep as they used to...                   | Anderson .Paak                                 |
+----+------------------------------------------------------------------+------------------------------------------------+
28 rows in set (0.000 sec)

--Mostrar todos los datos de las canciones que sean de género Rock.
-- Utilidad: Esta consulta sirve para dimensionar la tendencia del genero Rock dentro de la aplicacion. 
-- (Mismo criterio de tendencia con la anterior consulta)

SELECT * FROM Canciones WHERE Genero LIKE 'Rock';
+----+----------+----------------+--------------------+----------+--------+------------+
| Id | Id_Album | Reproducciones | Titulo             | Duracion | Genero | Fecha_Lanz |
+----+----------+----------------+--------------------+----------+--------+------------+
|  1 |        1 |        1200000 | Desarma y Sangra   | 00:04:55 | Rock   | 1980-05-10 |
|  2 |        2 |        2500000 | Demoliendo Hoteles | 00:03:28 | Rock   | 1983-09-15 |
|  5 |        5 |     1000000000 | Here Comes The Sun | 00:03:05 | Rock   | 1969-09-26 |
| 13 |       13 |         450000 | Cheques            | 00:04:12 | Rock   | 1997-01-01 |
| 14 |       14 |       25000000 | 11 y 6             | 00:04:55 | Rock   | 1992-06-01 |
| 17 |       17 |       20000000 | De Musica Ligera   | 00:03:32 | Rock   | 1990-08-17 |
+----+----------+----------------+--------------------+----------+--------+------------+
6 rows in set (0.001 sec)





--IS NULL 


--Mostrar los datos importantes de las familias que no posean un plan

-- Utilidad: Esta consulta nos puede servir para revisar que familias no tienen un plan asignado y
-- en ese caso revisar si son familias inactivas, o el plan se les acabo hace poco.

UPDATE familias SET id_plan=NULL WHERE id=1 OR id=2 OR id=3; -- Utilizacion del trigger actualizarFechaPlan
Query OK, 3 rows affected (0.014 sec)
Rows matched: 3  Changed: 3  Warnings: 0


SELECT * FROM familias WHERE id_plan IS NULL;
+----+---------+----------+-------------+----------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan | Cant_Usuarios |
+----+---------+----------+-------------+----------+---------------+
|  1 |    NULL |        1 | NULL        | NULL     |             4 |
|  2 |    NULL |        2 | NULL        | NULL     |             5 |
|  3 |    NULL |        3 | NULL        | NULL     |             2 |
+----+---------+----------+-------------+----------+---------------+
3 rows in set (0.007 sec)

-- Mostrar los datos de las canciones sin letra cargada.

-- Utilidad: Esta consulta sirve para revisar que canciones no tiene una letra asignada y sacar conclusiones
-- de que se puede hacer y reveer en caso de ser canciones de suma importancia.

SELECT Id, Titulo, Reproducciones, Genero, Duracion FROM Canciones WHERE Id IN(SELECT Id_Cancion FROM Letras WHERE Letra IS NULL);
+----+-----------------------+----------------+------------------+----------+
| Id | Titulo                | Reproducciones | Genero           | Duracion |
+----+-----------------------+----------------+------------------+----------+
|  1 | Desarma y Sangra      |        1200000 | Rock             | 00:04:55 |
| 10 | Cellophane            |        1500000 | Psychedelic Rock | 00:04:16 |
| 16 | Feel Good Inc.        |      300000000 | Alternative Rock | 00:03:42 |
| 25 | Yes Im Changing       |         920000 | Psychedelic Pop  | 00:04:30 |
| 29 | DARE                  |        4300000 | Synthpop         | 00:04:04 |
| 35 | A los jovenes de ayer |         760000 | Progressive Rock | 00:06:53 |
+----+-----------------------+----------------+------------------+----------+
6 rows in set (0.045 sec)




--NOT IN


--Mostrar los datos importantes de los usuarios que no son de Argentina.

--Utilidad: Nos ayuda a ver la dimension y globalizacion de la aplicacion alrededor del mundo, y revisando
-- casos puntuales en caso de tener inconvenientes con usuarios extranjeros (gracias al mail).

SELECT Email, Nombre, Pais FROM Usuarios WHERE Pais NOT IN (SELECT Pais FROM Usuarios WHERE Pais = 'Argentina');
+-------------------------+------------------+----------+
| Email                   | Nombre           | Pais     |
+-------------------------+------------------+----------+
| anam147@gmail.com       | Ana Morales      | Colombia |
| andresl159@gmail.com    | Andres Lopez     | Peru     |
| camilar951@gmail.com    | Camila Rojas     | Espana   |
| carlosd789@gmail.com    | Carlos Diaz      | Uruguay  |
| daniellar147@gmail.com  | Daniella Rivas   | Colombia |
| elenag456@gmail.com     | Elena Gutierrez  | Honduras |
| fedes456@gmail.com      | Federico Soto    | Mexico   |
| gabriell852@gmail.com   | Gabriel Luna     | Paraguay |
| julianao741@gmail.com   | Juliana Ortiz    | Ecuador  |
| laurar258@gmail.com     | Laura Ramos      | Chile    |
| luciaf321@gmail.com     | Lucia Fernandez  | Chile    |
| martinb369@gmail.com    | Martin Bravo     | Chile    |
| miguels147@gmail.com    | Miguel Salas     | Bolivia  |
| paulac369@gmail.com     | Paula Cabrera    | Uruguay  |
| pedrom654@gmail.com     | Pedro Morales    | Espana   |
| ricardop369@gmail.com   | Ricardo Pena     | Uruguay  |
| rominah258@gmail.com    | Romina Herrera   | Espana   |
| sebastianm258@gmail.com | Sebastian Mendez | Peru     |
| sofiar987@gmail.com     | Sofia Ruiz       | Mexico   |
+-------------------------+------------------+----------+
19 rows in set (0.007 sec)


--Mostrar todos los datos de aquellas familias que no tienen usuarios argentinos

-- Utilidad: Lo mismo que la consulta anterior pero con un enfoque mas agrupado, con las familias y los planes.

select * from familias where id not in(select id_familia from usuarios where pais like 'Argentina');
+----+---------+----------+-------------+------------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan   | Cant_Usuarios |
+----+---------+----------+-------------+------------+---------------+
|  4 |       1 |      204 | 2024-04-01  | 2025-05-11 |             1 |
|  5 |       4 |      205 | 2022-10-01  | 2022-11-01 |             1 |
|  7 |       2 |      207 | 2023-07-01  | 2024-07-01 |             2 |
| 10 |       3 |      210 | 2025-07-01  | 2026-03-09 |             3 |
+----+---------+----------+-------------+------------+---------------+
4 rows in set (0.002 sec)




--IN 


--Mostrar las canciones de género Rock o Funk.

-- Utilidad: Esta consulta nos permite visualizar los datos de las canciones en base a dos de los generos
-- mas atrapantes seguramente de la aplicacion.

SELECT Titulo, Genero FROM Canciones WHERE Genero IN (SELECT Genero FROM Canciones WHERE Genero = 'Rock' OR Genero = 'Funk');
+--------------------+--------+
| Titulo             | Genero |
+--------------------+--------+
| Desarma y Sangra   | Rock   |
| Demoliendo Hoteles | Rock   |
| Here Comes The Sun | Rock   |
| Back Pocket        | Funk   |
| Cheques            | Rock   |
| 11 y 6             | Rock   |
| De Musica Ligera   | Rock   |
| Come Down          | Funk   |
+--------------------+--------+
8 rows in set (0.005 sec)


--  Mostrar a los usuarios argentinos y uruguayos

--Utilidad: Esta consulta sirve para darle un enfoque mas cercano a aquellos usuarios
-- pertenecientes tanto de Uruguay como Argentina, ubicando a dichos usuarios por su nombre
-- y revisar si existe cierta similitud en su actividad en la aplicacion.

 SELECT Nombre, Pais FROM Usuarios WHERE Pais IN (SELECT Pais FROM Usuarios WHERE Pais LIKE 'Argentina' OR Pais LIKE 'Uruguay');
+------------------+-----------+
| Nombre           | Pais      |
+------------------+-----------+
| Carla Martinez   | Argentina |
| Carlos Diaz      | Uruguay   |
| Diego Castro     | Argentina |
| Francisco Correa | Argentina |
| Juan Perez       | Argentina |
| Maria Gomez      | Argentina |
| Nicolas Vega     | Argentina |
| Paula Cabrera    | Uruguay   |
| Ricardo Pena     | Uruguay   |
| Valeria Torres   | Argentina |
+------------------+-----------+
10 rows in set (0.018 sec)



--BETWEEN


--Mostrar los datos importantes de las canciones lanzadas entre 1980 y 1990.

--Utilidad: Permite analizar que canciones pertenecen a una epoca o decada especifica, 
-- util para generar playlists tematicas o reportes historicos.


SELECT Id, Titulo, Duracion, Genero, Fecha_Lanz FROM Canciones WHERE YEAR(Fecha_Lanz) BETWEEN 1980 AND 1990;
+----+-----------------------+----------+------------------+------------+
| Id | Titulo                | Duracion | Genero           | Fecha_Lanz |
+----+-----------------------+----------+------------------+------------+
|  1 | Desarma y Sangra      | 00:04:55 | Rock             | 1980-05-10 |
|  2 | Demoliendo Hoteles    | 00:03:28 | Rock             | 1983-09-15 |
|  8 | Have you heard        | 00:05:38 | Jazz             | 1982-04-01 |
| 17 | De Musica Ligera      | 00:03:32 | Rock             | 1990-08-17 |
| 35 | A los jovenes de ayer | 00:06:53 | Progressive Rock | 1980-05-10 |
+----+-----------------------+----------+------------------+------------+
5 rows in set (0.004 sec)


--Mostrar todos los datos relevantes de aquellos artistas cuya audiencia mensual(oyentes mensuales) esta entre 100.000 y 500.000

--Utilidad: Permite identificar artistas de popularidad media, utiles para estrategias de promocion o descubrimiento musical.

SELECT Nombre, Oyentes_Mensuales FROM Artistas WHERE Oyentes_Mensuales BETWEEN 100000 AND 500000;
+----------------------------------+-------------------+
| Nombre                           | Oyentes_Mensuales |
+----------------------------------+-------------------+
| Seru Giran                       |            120000 |
| Charly Garcia                    |            450000 |
| Weather Report                   |            200000 |
| Frank Zappa                      |            180000 |
| Pat Metheny Group                |            140000 |
| Vulfpeck                         |            400000 |
| King Gizzard & The Lizard Wizard |            350000 |
| Snarky Puppy                     |            450000 |
+----------------------------------+-------------------+
8 rows in set (0.003 sec)





--Funciones Fecha 


--Mostrar el año de lanzamiento de todos los álbumes.

--Utilidad: Permite visualizar rapidamente la distribucion temporal de los lanzamientos y 
-- analizar tendencias musicales por anio.


SELECT Nombre, YEAR(Fecha_Lanz) AS "Anio Lanzamiento" FROM Albumes;
+----------------------------------------+------------------+
| Nombre                                 | Anio Lanzamiento |
+----------------------------------------+------------------+
| Bicicleta                              |             1980 |
| Clics Modernos                         |             1983 |
| Heavy Weather                          |             1977 |
| Apostrophe                             |             1974 |
| Abbey Road                             |             1969 |
| Their Satanic Majesties Second Request |             1996 |
| This Is Happening                      |             2010 |
| Letter From Home                       |             1982 |
| Thrill of the Arts                     |             2015 |
| Im In Your Mind                        |             2014 |
| Currents                               |             2015 |
| Kind of Blue                           |             1959 |
| Spinetta y los Socios del Desierto     |             1997 |
| El Amor Despu?s del Amor               |             1992 |
| We Like It Here                        |             2014 |
| Demon Days                             |             2005 |
| Canci?n Animal                         |             1990 |
| Discovery                              |             2001 |
| Malibu                                 |             2016 |
| Choose Your Weapon                     |             2015 |
+----------------------------------------+------------------+
20 rows in set (0.003 sec)


-- Mostrar todos los datos de aquellas familias que tienen un plan de un año o mas.

--Utilidad: Permite conocer que usuarios tienen suscripciones prolongadas, util para retencion de clientes y analisis de ingresos a largo plazo.


SELECT * FROM familias WHERE DATEDIFF(Fin_Plan, Inicio_Plan) >= 365;
+----+---------+----------+-------------+------------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan   | Cant_Usuarios |
+----+---------+----------+-------------+------------+---------------+
|  2 |       3 |      202 | 2024-02-01  | 2025-02-01 |             5 |
|  4 |       1 |      204 | 2024-04-01  | 2025-05-11 |             1 |
|  6 |       3 |      206 | 2023-06-01  | 2024-06-01 |             6 |
|  7 |       2 |      207 | 2023-07-01  | 2024-07-01 |             2 |
+----+---------+----------+-------------+------------+---------------+
4 rows in set (0.001 sec)





--GROUP BY


--Mostrar la cantidad de usuarios de cada país.

--Utilidad: Facilita el analisis de la distribucion geografica de los usuarios para 
-- estrategias de marketing y expansion.


SELECT Pais, COUNT(*) as "Cantidad Usuarios" FROM Usuarios GROUP BY Pais;
+-----------+-------------------+
| Pais      | Cantidad Usuarios |
+-----------+-------------------+
| Argentina |                 7 |
| Bolivia   |                 1 |
| Chile     |                 3 |
| Colombia  |                 2 |
| Ecuador   |                 1 |
| Espana    |                 3 |
| Honduras  |                 1 |
| Mexico    |                 2 |
| Paraguay  |                 1 |
| Peru      |                 2 |
| Uruguay   |                 3 |
+-----------+-------------------+
11 rows in set (0.008 sec)


--Mostrar los distintos generos de canciones que existen

--Utilidad: Permite conocer la diversidad musical disponible en la plataforma y 
-- gestionar catalogos por genero.


SELECT Genero FROM Canciones GROUP BY Genero;
+-------------------+
| Genero            |
+-------------------+
| Acoustic Rock     |
| Alternative Rock  |
| Dance-punk        |
| Electronic        |
| Experimental Rock |
| Funk              |
| Funk Rock         |
| Funk/Soul         |
| Indie Rock        |
| Jazz              |
| Jazz Fusion       |
| Jazz Pop          |
| Neo-Soul          |
| Progressive Rock  |
| Psychedelic Pop   |
| Psychedelic Rock  |
| Rock              |
| Synthpop          |
| Trip Hop          |
+-------------------+
19 rows in set (0.002 sec)








--HAVING


--Mostrar las canciones que duran mas de 3 minutos.

--Utilidad: Permite filtrar canciones segun su duracion, util para generar listas de 
-- reproduccion o estudios sobre estructura musical.


SELECT titulo, Duracion FROM Canciones GROUP BY titulo, Duracion HAVING Duracion > '00:03:00';
+----------------------------------+----------+
| titulo                           | Duracion |
+----------------------------------+----------+
| 11 y 6                           | 00:04:55 |
| A los jovenes de ayer            | 00:06:53 |
| Am I In Heaven?                  | 00:07:00 |
| Anemone                          | 00:05:12 |
| Back Pocket                      | 00:03:52 |
| Birdland                         | 00:05:58 |
| Breathing Underwater             | 00:05:44 |
| By Fire                          | 00:05:00 |
| Cellophane                       | 00:04:16 |
| Cheques                          | 00:04:12 |
| Come Down                        | 00:03:22 |
| Come Together                    | 00:04:20 |
| DARE                             | 00:04:04 |
| De Musica Ligera                 | 00:03:32 |
| Demoliendo Hoteles               | 00:03:28 |
| Desarma y Sangra                 | 00:04:55 |
| Dont Eat the Yellow Snow         | 00:03:20 |
| Drunk Girls                      | 00:03:57 |
| El Manana                        | 00:03:50 |
| Eventually                       | 00:05:19 |
| Feel Good Inc.                   | 00:03:42 |
| Freddie Freeloader               | 00:09:46 |
| Funky Duck                       | 00:03:06 |
| Harder, Better, Faster, Stronger | 00:03:45 |
| Have you heard                   | 00:05:38 |
| Here Comes The Sun               | 00:03:05 |
| Hot Water                        | 00:03:47 |
| Laputa                           | 00:03:18 |
| So What                          | 00:09:22 |
| The Less I Know the Better       | 00:03:36 |
| The Waters                       | 00:05:26 |
| Veridis Quo                      | 00:05:45 |
| What About Me?                   | 00:07:00 |
| Yes Im Changing                  | 00:04:30 |
+----------------------------------+----------+
34 rows in set (0.004 sec)


-- Mostrar las canciones que tengan 30000000 reproducciones o mas y de que album provienen

--Utilidad: Identifica los temas mas populares por album, util para estadisticas 
-- de exito y promocion de contenido.


SELECT C.Titulo as 'Titulo de la cancion', C.Reproducciones, A.Nombre AS Album FROM Canciones C INNER JOIN Albumes A ON A.Id = C.Id GROUP BY a.nombre HAVING reproducciones >= 30000000;
+----------------------------------+----------------+--------------+
| Titulo de la cancion             | Reproducciones | Album        |
+----------------------------------+----------------+--------------+
| Here Comes The Sun               |     1000000000 | Abbey Road   |
| The Less I Know the Better       |       80000000 | Currents     |
| Feel Good Inc.                   |      300000000 | Demon Days   |
| Harder, Better, Faster, Stronger |      500000000 | Discovery    |
| So What                          |       30000000 | Kind of Blue |
+----------------------------------+----------------+--------------+
5 rows in set (0.019 sec)



--ORDER BY 


--Mostrar todos los datos de las playlists ordenados de mayor a menor duración.

--Utilidad: Permite ver cuales son las playlists mas extensas, util para entender 
-- habitos de escucha o promover contenido largo.


SELECT * FROM Playlists ORDER BY Duracion DESC;
+----+-----------------------+----------------------+----------+----------+
| Id | Email_user            | Nombre               | Duracion | Cantidad |
+----+-----------------------+----------------------+----------+----------+
|  1 | juanp123@gmail.com    | Rock Argentino       | 01:15:00 |       18 |
| 12 | laurar258@gmail.com   | Jazz Nights          | 01:12:00 |       14 |
|  4 | luciaf321@gmail.com   | Beatles Classics     | 01:10:00 |       16 |
|  3 | carlosd789@gmail.com  | Experimental & Zappa | 01:05:00 |       14 |
| 13 | fedes456@gmail.com    | Rock Alternativo     | 01:05:00 |       13 |
| 10 | camilar951@gmail.com  | Psychedelic Drive    | 01:02:00 |       13 |
| 15 | ricardop369@gmail.com | Electronica Total    | 01:00:00 |       12 |
|  7 | andresl159@gmail.com  | Dance / Indie        | 01:00:00 |       12 |
| 11 | nicolasv357@gmail.com | Indie Dreams         | 00:58:00 |       10 |
| 16 | julianao741@gmail.com | Clasicos del Pop     | 00:55:00 |       11 |
|  5 | pedrom654@gmail.com   | Psych & Garage       | 00:55:00 |       11 |
| 14 | anam147@gmail.com     | Soul Vibes           | 00:50:00 |        9 |
|  2 | mariag456@gmail.com   | Jazz Fusion          | 00:50:00 |       12 |
|  8 | valeriat753@gmail.com | Guitar Jazz          | 00:48:00 |        9 |
|  6 | sofiar987@gmail.com   | Funk Essentials      | 00:45:00 |       10 |
|  9 | diegoc852@gmail.com   | Tight Grooves        | 00:40:00 |        8 |
+----+-----------------------+----------------------+----------+----------+
16 rows in set (0.001 sec)

--Mostrar las canciones lanzadas despues del 2000 ordenadas de menor a mayor reproduccion.

--Utilidad: Ayuda a identificar canciones recientes menos o mas escuchadas, 
-- util para sugerencias o campañas de visibilidad.


SELECT Titulo, Fecha_Lanz, Reproducciones FROM Canciones WHERE YEAR(Fecha_Lanz) >= 2000 ORDER BY Reproducciones ASC;
+----------------------------------+------------+----------------+
| Titulo                           | Fecha_Lanz | Reproducciones |
+----------------------------------+------------+----------------+
| By Fire                          | 2015-05-01 |         210000 |
| Am I In Heaven?                  | 2014-04-29 |         300000 |
| Veridis Quo                      | 2001-03-13 |         300000 |
| El Manana                        | 2005-05-11 |         670000 |
| Drunk Girls                      | 2010-05-17 |         800000 |
| Eventually                       | 2015-07-17 |         850000 |
| Yes Im Changing                  | 2015-07-17 |         920000 |
| Laputa                           | 2015-05-01 |         980000 |
| Funky Duck                       | 2015-08-14 |        1200000 |
| What About Me?                   | 2014-02-25 |        1500000 |
| Cellophane                       | 2016-04-29 |        1500000 |
| The Waters                       | 2016-01-15 |        1700000 |
| Breathing Underwater             | 2015-05-01 |        2000000 |
| Back Pocket                      | 2015-08-14 |        2100000 |
| 1612                             | 2015-08-14 |        2200000 |
| DARE                             | 2005-05-11 |        4300000 |
| Hot Water                        | 2014-04-29 |        5000000 |
| Come Down                        | 2016-01-15 |        9000000 |
| The Less I Know the Better       | 2015-07-17 |       80000000 |
| Feel Good Inc.                   | 2005-05-11 |      300000000 |
| Harder, Better, Faster, Stronger | 2001-03-13 |      500000000 |
+----------------------------------+------------+----------------+
21 rows in set (0.002 sec)




--COUNT 

--Mostrar la cantidad de canciones de cada album.

--Utilidad: Permite conocer cuantos temas contiene cada album, util para estadisticas 
-- del catalogo o control de contenido.


SELECT A.Nombre, COUNT(C.Id) as 'Cantidad de canciones' FROM Albumes A INNER JOIN Canciones C ON A.Id=C.Id_Album GROUP BY A.Id;
+----------------------------------------+-----------------------+
| Nombre                                 | Cantidad de canciones |
+----------------------------------------+-----------------------+
| Bicicleta                              |                     2 |
| Clics Modernos                         |                     1 |
| Heavy Weather                          |                     1 |
| Apostrophe                             |                     1 |
| Abbey Road                             |                     2 |
| Their Satanic Majesties Second Request |                     1 |
| This Is Happening                      |                     1 |
| Letter From Home                       |                     1 |
| Thrill of the Arts                     |                     3 |
| Im In Your Mind                        |                     3 |
| Currents                               |                     3 |
| Kind of Blue                           |                     2 |
| Spinetta y los Socios del Desierto     |                     1 |
| El Amor Despu?s del Amor               |                     1 |
| We Like It Here                        |                     1 |
| Demon Days                             |                     3 |
| Canci?n Animal                         |                     1 |
| Discovery                              |                     2 |
| Malibu                                 |                     2 |
| Choose Your Weapon                     |                     3 |
+----------------------------------------+-----------------------+
20 rows in set (0.001 sec)


-- Mostrar la cantidad de tipo de planes que hay asignados en cada familia

--Utilidad: Permite analizar la distribucion de tipos de planes contratados, 
-- util para informes de ventas o gestion comercial.


select nombre, count(*) 'Cantidad' from planes p inner join familias f on p.id=f.id_plan group by nombre;
+------------+----------+
| nombre     | Cantidad |
+------------+----------+
| Duo        |        2 |
| Estudiante |        2 |
| Familiar   |        4 |
| Individual |        2 |
+------------+----------+
4 rows in set (0.001 sec)






--SUM


--Mostrar la ganancia proveniente de planes por mes de la empresa.

--Utilidad: Calcula el ingreso mensual total proveniente de las suscripciones activas, 
-- util para reportes financieros.


SELECT SUM(P.Costo_Mes) AS "Ganancia por mes" FROM Planes P iNNER JOIN Familias F WHERE P.Id = F.Id_Plan;
+------------------+
| Ganancia por mes |
+------------------+
|           119.90 |
+------------------+
1 row in set (0.000 sec)



--Mostrar la suma de la cantidad de canciones en todas las playlists.

--Utilidad: Permite conocer el volumen total de canciones distribuidas en las playlists de los usuarios, y el
-- uso activo de playlists en la aplicacion.

SELECT SUM(Cantidad) as "Cantidad de canciones total en playlists" FROM Playlists;
+------------------------------------------+
| Cantidad de canciones total en playlists |
+------------------------------------------+
|                                      192 |
+------------------------------------------+





--MAX

-- Mostrar al artista mas escuchado

--Utilidad: Permite identificar al artista con mayor popularidad, util para rankings o 
-- analisis de tendencias.


select * from artistas where oyentes_mensuales=(select max(oyentes_mensuales) from artistas);
+----+-------------+-------------------+----------------------------+
| Id | Nombre      | Oyentes_Mensuales | Descripcion                |
+----+-------------+-------------------+----------------------------+
|  5 | The Beatles |          75000000 | Banda britanica legendaria |
+----+-------------+-------------------+----------------------------+
1 row in set (0.010 sec)


--  Mostrar la cancion mas reproducida

--Utilidad: Muestra la cancion mas exitosa de toda la plataforma, 
-- util para rankings globales o campañas destacadas.


select * from canciones where reproducciones=(select max(reproducciones) from canciones);
+----+----------+----------------+--------------------+----------+--------+------------+
| Id | Id_Album | Reproducciones | Titulo             | Duracion | Genero | Fecha_Lanz |
+----+----------+----------------+--------------------+----------+--------+------------+
|  5 |        5 |     1000000000 | Here Comes The Sun | 00:03:05 | Rock   | 1969-09-26 |
+----+----------+----------------+--------------------+----------+--------+------------+
1 row in set (0.004 sec)



--MIN


--Mostrar todos los datos del álbum de menor duración.

--Utilidad: Permite conocer cual es el album mas corto, util para estudios de 
-- produccion o analisis de formato.


SELECT * FROM Albumes WHERE Duracion = (SELECT MIN(Duracion) FROM Albumes);
+----+------------+--------------------+----------------+----------+------------+
| Id | Id_Artista | Nombre             | Cant_Canciones | Duracion | Fecha_Lanz |
+----+------------+--------------------+----------------+----------+------------+
|  9 |          9 | Thrill of the Arts |             10 | 00:33:00 | 2015-08-14 |
+----+------------+--------------------+----------------+----------+------------+
1 row in set (0.002 sec)


--Mostrar las canciones de la playlist con menor duracion.

--Utilidad: Permite ver que temas forman parte de la playlist mas corta, 
-- util para recomendaciones o analisis de comportamiento del usuario.


SELECT Id, TItulo, Duracion, Genero FROM Canciones where Id 
IN(SELECT Id_Cancion FROM Playlists_Canciones WHERE Id_Playlist 
IN(SELECT Id FROM Playlists WHERE Duracion=(SELECT MIN(Duracion) FROM Playlists)));

+----+--------------------+----------+----------+
| Id | TItulo             | Duracion | Genero   |
+----+--------------------+----------+----------+
|  2 | Demoliendo Hoteles | 00:03:28 | Rock     |
| 19 | Come Down          | 00:03:22 | Funk     |
| 26 | Veridis Quo        | 00:05:45 | Trip Hop |
+----+--------------------+----------+----------+
3 rows in set (0.010 sec)





--AVG

-- Mostrar el promedio de reproducciones de las canciones de genero rock

--Utilidad: Permite conocer el promedio de reproducciones dentro del genero rock, 
-- util para analizar su nivel de popularidad general.

select genero, avg(reproducciones) as 'Promedio de reproducciones' from canciones where genero like'Rock';
+--------+----------------------------+
| genero | Promedio de reproducciones |
+--------+----------------------------+
| Rock   |             174858333.3333 |
+--------+----------------------------+
1 row in set (0.004 sec)

-- Mostrar el promedio de costo por mes de aquellos planes cuyo inicio o fin correspondan al año 2025

--Utilidad: Permite calcular el promedio de precios de los planes activos o iniciados en 2025, 
-- util para proyecciones financieras.


select avg(costo_mes)as 'Promedio de costo por mes' from planes where id in(select id_plan from familias where year(inicio_plan)=2025 or year(fin_plan)=2025);
+---------------------------+
| Promedio de costo por mes |
+---------------------------+
|                 10.323333 |
+---------------------------+
1 row in set (0.001 sec)


--INNER JOIN


--Mostrar el titulo y el álbum al que pertenece cada canción.

--Utilidad: Permite relacionar las canciones con sus respectivos albumes, 
-- util para consultas de catalogo y visualizacion de contenido.


SELECT C.Titulo AS "Titulo Cancion", A.Nombre AS "Nombre Album" FROM Canciones C INNER JOIN Albumes A WHERE C.Id_Album = A.Id;
+----------------------------------+----------------------------------------+
| Titulo Cancion                   | Nombre Album                           |
+----------------------------------+----------------------------------------+
| Desarma y Sangra                 | Bicicleta                              |
| A los jovenes de ayer            | Bicicleta                              |
| Demoliendo Hoteles               | Clics Modernos                         |
| Birdland                         | Heavy Weather                          |
| Dont Eat the Yellow Snow         | Apostrophe                             |
| Here Comes The Sun               | Abbey Road                             |
| Come Together                    | Abbey Road                             |
| Anemone                          | Their Satanic Majesties Second Request |
| Drunk Girls                      | This Is Happening                      |
| Have you heard                   | Letter From Home                       |
| Back Pocket                      | Thrill of the Arts                     |
| 1612                             | Thrill of the Arts                     |
| Funky Duck                       | Thrill of the Arts                     |
| Cellophane                       | Im In Your Mind                        |
| Hot Water                        | Im In Your Mind                        |
| Am I In Heaven?                  | Im In Your Mind                        |
| The Less I Know the Better       | Currents                               |
| Eventually                       | Currents                               |
| Yes Im Changing                  | Currents                               |
| So What                          | Kind of Blue                           |
| Freddie Freeloader               | Kind of Blue                           |
| Cheques                          | Spinetta y los Socios del Desierto     |
| 11 y 6                           | El Amor Despu?s del Amor               |
| What About Me?                   | We Like It Here                        |
| Feel Good Inc.                   | Demon Days                             |
| El Manana                        | Demon Days                             |
| DARE                             | Demon Days                             |
| De Musica Ligera                 | Canci?n Animal                         |
| Harder, Better, Faster, Stronger | Discovery                              |
| Veridis Quo                      | Discovery                              |
| Come Down                        | Malibu                                 |
| The Waters                       | Malibu                                 |
| Breathing Underwater             | Choose Your Weapon                     |
| By Fire                          | Choose Your Weapon                     |
| Laputa                           | Choose Your Weapon                     |
+----------------------------------+----------------------------------------+
35 rows in set (0.002 sec)


--Un usuario quiere saber de que canción y artista viene ésta letra: "Paso el tiempo demoliendo hoteles"

--Utilidad: Permite identificar a que cancion pertenece una letra determinada, 
-- util para funciones de busqueda o reconocimiento de letras.


SELECT C.Titulo, L.Autor, L.Letra FROM Letras L INNER JOIN Canciones C on C.Id = L.Id WHERE L.Letra LIKE 'Paso el tiempo demoliendo hoteles';
+--------------------+---------------+-----------------------------------+
| titulo             | autor         | letra                             |
+--------------------+---------------+-----------------------------------+
| Demoliendo Hoteles | Charly Garcia | Paso el tiempo demoliendo hoteles |
+--------------------+---------------+-----------------------------------+



--Subconsultas

--Mostrar el id admin de aquellos usuarios que son admin en su familia

--Utilidad: Permite verificar que usuarios tienen rol de administradores dentro de una familia, 
-- util para control de cuentas y permisos.

select u.email as 'Email', u.nombre as 'Nombre', f.id_admin as 'Id admin' from familias f inner join usuarios u on f.id=u.id_familia where u.email in(select email from usuarios where es_admin=true);
+-----------------------+-----------------+----------+
| Email                 | Nombre          | Id admin |
+-----------------------+-----------------+----------+
| juanp123@gmail.com    | Juan Perez      |      201 |
| mariag456@gmail.com   | Maria Gomez     |      202 |
| carlosd789@gmail.com  | Carlos Diaz     |      203 |
| luciaf321@gmail.com   | Lucia Fernandez |      204 |
| pedrom654@gmail.com   | Pedro Morales   |      205 |
| sofiar987@gmail.com   | Sofia Ruiz      |      206 |
| andresl159@gmail.com  | Andres Lopez    |      207 |
| valeriat753@gmail.com | Valeria Torres  |      208 |
| diegoc852@gmail.com   | Diego Castro    |      209 |
| camilar951@gmail.com  | Camila Rojas    |      210 |
+-----------------------+-----------------+----------+
10 rows in set (0.001 sec)


--Mostrar los datos relevantes de aquellos usuarios que no tienen una playlist creada.(posibles nuevos usuarios)

--Utilidad: Identifica usuarios sin playlists creadas, util para estrategias de 
-- fidelizacion o recomendacion personalizada.


SELECT Email, Nombre, Pais FROM Usuarios WHERE Email NOT IN (SELECT Email_user FROM Playlists);
+-------------------------+------------------+-----------+
| Email                   | Nombre           | Pais      |
+-------------------------+------------------+-----------+
| carlam963@gmail.com     | Carla Martinez   | Argentina |
| daniellar147@gmail.com  | Daniella Rivas   | Colombia  |
| elenag456@gmail.com     | Elena Gutierrez  | Honduras  |
| franciscoc789@gmail.com | Francisco Correa | Argentina |
| gabriell852@gmail.com   | Gabriel Luna     | Paraguay  |
| martinb369@gmail.com    | Martin Bravo     | Chile     |
| miguels147@gmail.com    | Miguel Salas     | Bolivia   |
| paulac369@gmail.com     | Paula Cabrera    | Uruguay   |
| rominah258@gmail.com    | Romina Herrera   | Espana    |
| sebastianm258@gmail.com | Sebastian Mendez | Peru      |
+-------------------------+------------------+-----------+
10 rows in set (0.016 sec)


-- Cursores
-- Crear un procedimiento que muestre un listado de los datos relevantes de aquellos usuarios que son admins de la familia, 
-- sumado a su cantidad de playlists

-- Utiilidad: Este procedimiento nos puede servir para hacer un listado de datos relevantes de los usuarios,
-- y tambien ver su cantidad de playlists, lo que nos puede decir que tan activo es el admin en la aplicacion.

DELIMITER //

CREATE PROCEDURE usuariosAdmin()
BEGIN
    DECLARE v_nombre VARCHAR(50);
    DECLARE v_email VARCHAR(30);
    DECLARE v_contrasenia VARCHAR(30);
    DECLARE v_playlists INT;
    DECLARE cont INT DEFAULT 0;
    DECLARE fin_cursor BOOLEAN DEFAULT FALSE;

    DECLARE admins_cursor CURSOR FOR
        SELECT Nombre, Email, Contrasenia
        FROM Usuarios
        WHERE Es_Admin = TRUE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin_cursor = TRUE;

    OPEN admins_cursor;

    bucle: LOOP
        FETCH admins_cursor INTO v_nombre, v_email, v_contrasenia;

        IF fin_cursor THEN
            LEAVE bucle;
        END IF;

        SET cont = cont + 1;
        IF cont > 10 THEN
            LEAVE bucle;
        END IF;

        SELECT COUNT(*) INTO v_playlists
        FROM Playlists
        WHERE Email_user = v_email;

        SELECT CONCAT(
            'Usuario N', cont, ' | Nombre: ', v_nombre,
            ' | Email: ', v_email,
            ' | Contrasenia: ', v_contrasenia,
            ' | Playlists: ', v_playlists
        ) AS resultado;
    END LOOP;

    CLOSE admins_cursor;
END //

DELIMITER ;

select email, nombre, contrasenia, es_Admin from usuarios where es_Admin=true;
+-----------------------+-----------------+---------------+----------+
| email                 | nombre          | contrasenia   | es_Admin |
+-----------------------+-----------------+---------------+----------+
| andresl159@gmail.com  | Andres Lopez    | a123ndres     |        1 |
| camilar951@gmail.com  | Camila Rojas    | cami4321      |        1 |
| carlosd789@gmail.com  | Carlos Diaz     | 123carlospass |        1 |
| diegoc852@gmail.com   | Diego Castro    | castro2025    |        1 |
| juanp123@gmail.com    | Juan Perez      | juan2025      |        1 |
| luciaf321@gmail.com   | Lucia Fernandez | lucia2024     |        1 |
| mariag456@gmail.com   | Maria Gomez     | mariapass99   |        1 |
| pedrom654@gmail.com   | Pedro Morales   | morales2023   |        1 |
| sofiar987@gmail.com   | Sofia Ruiz      | sofiapass22   |        1 |
| valeriat753@gmail.com | Valeria Torres  | vale5678      |        1 |
+-----------------------+-----------------+---------------+----------+
10 rows in set (0.143 sec)

call usuariosAdmin;
+---------------------------------------------------------------------------------------------------------+
| resultado                                                                                               |
+---------------------------------------------------------------------------------------------------------+
| Usuario N1 | Nombre: Andres Lopez | Email: andresl159@gmail.com | Contrasenia: a123ndres | Playlists: 1 |
+---------------------------------------------------------------------------------------------------------+
1 row in set (0.011 sec)

+--------------------------------------------------------------------------------------------------------+
| resultado                                                                                              |
+--------------------------------------------------------------------------------------------------------+
| Usuario N2 | Nombre: Camila Rojas | Email: camilar951@gmail.com | Contrasenia: cami4321 | Playlists: 1 |
+--------------------------------------------------------------------------------------------------------+
1 row in set (0.016 sec)

+------------------------------------------------------------------------------------------------------------+
| resultado                                                                                                  |
+------------------------------------------------------------------------------------------------------------+
| Usuario N3 | Nombre: Carlos Diaz | Email: carlosd789@gmail.com | Contrasenia: 123carlospass | Playlists: 1 |
+------------------------------------------------------------------------------------------------------------+
1 row in set (0.020 sec)

+---------------------------------------------------------------------------------------------------------+
| resultado                                                                                               |
+---------------------------------------------------------------------------------------------------------+
| Usuario N4 | Nombre: Diego Castro | Email: diegoc852@gmail.com | Contrasenia: castro2025 | Playlists: 1 |
+---------------------------------------------------------------------------------------------------------+
1 row in set (0.024 sec)

+----------------------------------------------------------------------------------------------------+
| resultado                                                                                          |
+----------------------------------------------------------------------------------------------------+
| Usuario N5 | Nombre: Juan Perez | Email: juanp123@gmail.com | Contrasenia: juan2025 | Playlists: 1 |
+----------------------------------------------------------------------------------------------------+
1 row in set (0.031 sec)

+-----------------------------------------------------------------------------------------------------------+
| resultado                                                                                                 |
+-----------------------------------------------------------------------------------------------------------+
| Usuario N6 | Nombre: Lucia Fernandez | Email: luciaf321@gmail.com | Contrasenia: lucia2024 | Playlists: 1 |
+-----------------------------------------------------------------------------------------------------------+
1 row in set (0.037 sec)

+---------------------------------------------------------------------------------------------------------+
| resultado                                                                                               |
+---------------------------------------------------------------------------------------------------------+
| Usuario N7 | Nombre: Maria Gomez | Email: mariag456@gmail.com | Contrasenia: mariapass99 | Playlists: 1 |
+---------------------------------------------------------------------------------------------------------+
1 row in set (0.046 sec)

+-----------------------------------------------------------------------------------------------------------+
| resultado                                                                                                 |
+-----------------------------------------------------------------------------------------------------------+
| Usuario N8 | Nombre: Pedro Morales | Email: pedrom654@gmail.com | Contrasenia: morales2023 | Playlists: 1 |
+-----------------------------------------------------------------------------------------------------------+
1 row in set (0.052 sec)

+--------------------------------------------------------------------------------------------------------+
| resultado                                                                                              |
+--------------------------------------------------------------------------------------------------------+
| Usuario N9 | Nombre: Sofia Ruiz | Email: sofiar987@gmail.com | Contrasenia: sofiapass22 | Playlists: 1 |
+--------------------------------------------------------------------------------------------------------+
1 row in set (0.057 sec)

+------------------------------------------------------------------------------------------------------------+
| resultado                                                                                                  |
+------------------------------------------------------------------------------------------------------------+
| Usuario N10 | Nombre: Valeria Torres | Email: valeriat753@gmail.com | Contrasenia: vale5678 | Playlists: 1 |
+------------------------------------------------------------------------------------------------------------+
1 row in set (0.063 sec)

Query OK, 10 rows affected (0.067 sec)


-- Mostrar los 10 albumes con mayor reproduccion en la aplicacion.

-- Utilidad: Este procedimiento nos permite visualizar los 10 albumes que mas impacto estan haciendo en
-- la aplicacion y sacar conclusiones sobre la tendencia de estos albumes (por genero o artista).

DELIMITER //

CREATE PROCEDURE albumes_top10()
BEGIN
    DECLARE v_id INT;
    DECLARE v_nombre VARCHAR(50);
    DECLARE v_total_reproducciones INT;
    DECLARE cont INT DEFAULT 0;
    DECLARE fin_cursor BOOLEAN DEFAULT FALSE;

    DECLARE albumes_cursor CURSOR FOR
        SELECT a.Id, a.Nombre, SUM(c.Reproducciones) AS TotalReproducciones
        FROM Albumes a
        LEFT JOIN Canciones c ON a.Id = c.Id_Album
        GROUP BY a.Id, a.Nombre
        ORDER BY TotalReproducciones DESC;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin_cursor = TRUE;

    OPEN albumes_cursor;

    bucle: LOOP
        FETCH albumes_cursor INTO v_id, v_nombre, v_total_reproducciones;

        IF fin_cursor THEN
            LEAVE bucle;
        END IF;

        SET cont = cont + 1;
        IF cont > 10 THEN
            LEAVE bucle;
        END IF;

        SELECT CONCAT(
            'Album N', cont, ': ', v_nombre,
            ' - Reproducciones Totales: ', v_total_reproducciones
        ) AS resultado;
    END LOOP;

    CLOSE albumes_cursor;
END //

DELIMITER ;


call albumes_top10;
+-----------------------------------------------------------+
| resultado                                                 |
+-----------------------------------------------------------+
| Álbum N1: Abbey Road - Reproducciones Totales: 1000180000  |
+-----------------------------------------------------------+
1 row in set (0.044 sec)

+---------------------------------------------------------+
| resultado                                               |
+---------------------------------------------------------+
| Álbum N2: Discovery - Reproducciones Totales: 500300000  |
+---------------------------------------------------------+
1 row in set (0.049 sec)

+----------------------------------------------------------+
| resultado                                                |
+----------------------------------------------------------+
| Álbum N3: Demon Days - Reproducciones Totales: 304970000  |
+----------------------------------------------------------+
1 row in set (0.055 sec)

+-------------------------------------------------------+
| resultado                                             |
+-------------------------------------------------------+
| Álbum N4: Currents - Reproducciones Totales: 81770000  |
+-------------------------------------------------------+
1 row in set (0.057 sec)

+-----------------------------------------------------------+
| resultado                                                 |
+-----------------------------------------------------------+
| Álbum N5: Kind of Blue - Reproducciones Totales: 55000000  |
+-----------------------------------------------------------+
1 row in set (0.059 sec)

+-----------------------------------------------------------------------+
| resultado                                                             |
+-----------------------------------------------------------------------+
| Álbum N6: El Amor Despues del Amor - Reproducciones Totales: 25000000  |
+-----------------------------------------------------------------------+
1 row in set (0.062 sec)

+-------------------------------------------------------------+
| resultado                                                   |
+-------------------------------------------------------------+
| Álbum N7: Cancion Animal - Reproducciones Totales: 20000000  |
+-------------------------------------------------------------+
1 row in set (0.066 sec)

+-----------------------------------------------------+
| resultado                                           |
+-----------------------------------------------------+
| Álbum N8: Malibu - Reproducciones Totales: 10700000  |
+-----------------------------------------------------+
1 row in set (0.070 sec)

+-------------------------------------------------------------+
| resultado                                                   |
+-------------------------------------------------------------+
| Álbum N9: Im In Your Mind - Reproducciones Totales: 6800000  |
+-------------------------------------------------------------+
1 row in set (0.072 sec)

+-----------------------------------------------------------------+
| resultado                                                       |
+-----------------------------------------------------------------+
| Álbum N10: Thrill of the Arts - Reproducciones Totales: 5500000  |
+-----------------------------------------------------------------+
1 row in set (0.075 sec)

Query OK, 0 rows affected (0.079 sec)


-- Procedimientos almacenados con parametros

--Procedimiento: insertar un nuevo usuario a la familia

-- Utilidad: Permite agregar de manera correcta y dinamica un nuevo usuario en la tabla Usuarios.


DELIMITER //

CREATE PROCEDURE InsertarUsuario(
    IN pEmail VARCHAR(50),
    IN pIdFamilia INT,
    IN pNombre VARCHAR(50),
    IN pPais VARCHAR(50),
    IN pContrasenia VARCHAR(50),
    IN pEsAdmin BOOLEAN
)
proc : BEGIN

    IF pEmail IS NULL OR pEmail = '' THEN
        SELECT 'Error: Email obligatorio' AS Resultado;
        LEAVE proc;
    END IF;

    IF pNombre IS NULL OR pNombre = '' THEN
        SELECT 'Error: Nombre obligatorio' AS Resultado;
        LEAVE proc;
    END IF;

  
    IF pContrasenia IS NULL OR CHAR_LENGTH(pContrasenia) < 5 THEN
        SELECT 'Error: Contrasenia debe tener al menos 8 caracteres' AS Resultado;
        LEAVE proc;
    END IF;

 
    IF pEsAdmin IS NULL OR (pEsAdmin <> 0 AND pEsAdmin <> 1) THEN
        SELECT 'Error: pEsAdmin debe ser 0 o 1' AS Resultado;
        LEAVE proc;
    END IF;

  
    INSERT INTO Usuarios (Email, Id_Familia, Nombre, Pais, Contrasenia, Es_admin)
    VALUES (pEmail, pIdFamilia, pNombre, pPais, pContrasenia, pEsAdmin);

    SELECT 'Usuario insertado correctamente' AS Resultado;
END//

DELIMITER ;


CALL InsertarUsuario('carlitos@gmail.com', 1, 'Carlos Perez', 'Argentina', '12345', FALSE);

select * from usuarios;
+-------------------------+------------+------------------+-----------+---------------+----------+
| Email                   | Id_Familia | Nombre           | Pais      | Contrasenia   | Es_admin |
+-------------------------+------------+------------------+-----------+---------------+----------+
| anam147@gmail.com       |          2 | Ana Morales      | Colombia  | ana789        |        0 |
| andresl159@gmail.com    |          7 | Andres Lopez     | Peru      | a123ndres     |        1 |
| camilar951@gmail.com    |         10 | Camila Rojas     | Espana    | cami4321      |        1 |
| carlam963@gmail.com     |          3 | Carla Martinez   | Argentina | carla2020     |        0 |
| carlitos@gmail.com      |          1 | Carlos Perez     | Argentina | 12345         |        0 |
| carlosd789@gmail.com    |          3 | Carlos Diaz      | Uruguay   | 123carlospass |        1 |
| daniellar147@gmail.com  |          7 | Daniella Rivas   | Colombia  | dani4567      |        0 |
| diegoc852@gmail.com     |          9 | Diego Castro     | Argentina | castro2025    |        1 |
| elenag456@gmail.com     |          6 | Elena Gutierrez  | Honduras  | elena1234     |        0 |
| fedes456@gmail.com      |          1 | Federico Soto    | Mexico    | fede123       |        0 |
| franciscoc789@gmail.com |          6 | Francisco Correa | Argentina | franco2021    |        0 |
| gabriell852@gmail.com   |          2 | Gabriel Luna     | Paraguay  | gabe1111      |        0 |
| juanp123@gmail.com      |          1 | Juan Perez       | Argentina | juan2025      |        1 |
| julianao741@gmail.com   |          2 | Juliana Ortiz    | Ecuador   | juli2023      |        0 |
| laurar258@gmail.com     |          1 | Laura Ramos      | Chile     | laura2022     |        0 |
| luciaf321@gmail.com     |          4 | Lucia Fernandez  | Chile     | lucia2024     |        1 |
| mariag456@gmail.com     |          2 | Maria Gomez      | Argentina | mariapass99   |        1 |
| martinb369@gmail.com    |          6 | Martin Bravo     | Chile     | martin987     |        0 |
| miguels147@gmail.com    |          6 | Miguel Salas     | Bolivia   | miguel321     |        0 |
| nicolasv357@gmail.com   |          1 | Nicolas Vega     | Argentina | nico9876      |        0 |
| paulac369@gmail.com     |         10 | Paula Cabrera    | Uruguay   | paula123      |        0 |
| pedrom654@gmail.com     |          5 | Pedro Morales    | Espana    | morales2023   |        1 |
| ricardop369@gmail.com   |          2 | Ricardo Pena     | Uruguay   | pena6543      |        0 |
| rominah258@gmail.com    |          6 | Romina Herrera   | Espana    | romina654     |        0 |
| sebastianm258@gmail.com |         10 | Sebastian Mendez | Peru      | sebas2023     |        0 |
| sofiar987@gmail.com     |          6 | Sofia Ruiz       | Mexico    | sofiapass22   |        1 |
| valeriat753@gmail.com   |          8 | Valeria Torres   | Argentina | vale5678      |        1 |
+-------------------------+------------+------------------+-----------+---------------+----------+
27 rows in set (0.001 sec)


-- Verificamos la validacion de datos
CALL InsertarUsuario('carlitos@gmail.com', 1, 'Carlos Perez', 'Argentina', 'lala', FALSE);
+-----------------------------------------------------+
| Resultado                                           |
+-----------------------------------------------------+
| Error: Contrasenia debe tener al menos 5 caracteres |
+-----------------------------------------------------+
1 row in set (0.001 sec)

Query OK, 0 rows affected (0.005 sec)


-- Mostrar los álbumes de un artista pasando el ID del artista

-- Utilidad: Permite consultar todos los albumes asociados a un artista especifico.

DELIMITER //

CREATE PROCEDURE ObtenerAlbumesPorArtista(IN id_art INT)
proc : BEGIN
    DECLARE artista_existe BOOLEAN;

    SET artista_existe = EXISTS (SELECT * FROM artistas WHERE id = id_art);

    IF NOT artista_existe THEN
        SELECT CONCAT('Error: No existe un artista con el id ', id_art) AS Resultado;
        LEAVE proc;
    END IF;

    SELECT a.nombre AS Album, a.fecha_lanz, a.duracion
    FROM albumes a
    WHERE a.id_artista = id_art;
END //

DELIMITER ;

CALL ObtenerAlbumesPorArtista(5);
+------------+------------+----------+
| Album      | fecha_lanz | duracion |
+------------+------------+----------+
| Abbey Road | 1969-09-26 | 00:47:23 |
+------------+------------+----------+


-- Verificamos la validacion de datos
call obteneralbumesporartista(34);
+---------------------------------------+
| Resultado                             |
+---------------------------------------+
| Error: No existe un artista con el id |
+---------------------------------------+
1 row in set (0.035 sec)

Query OK, 0 rows affected (0.037 sec)


-- Procedimientos almacenados sin parametros

-- Crear un procedimiento para mostrar la cancion mas popular de cada genero existente

-- Utilidad: Permite conocer la cancion con mayor cantidad de reproducciones dentro de cada genero.

DELIMITER //

CREATE PROCEDURE cancionMasPopularPorGenero()
BEGIN
    
    SELECT Genero, Id, Titulo, Reproducciones FROM Canciones c1 WHERE Reproducciones = (SELECT MAX(REPRODUCCIONES) FROM Canciones c2 WHERE c1.Genero=c2.Genero) GROUP BY Genero;

END

//

DELIMITER ;

call cancionMasPopularPorGenero();

+-------------------+----+----------------------------------+----------------+
| Genero            | Id | Titulo                           | Reproducciones |
+-------------------+----+----------------------------------+----------------+
| Acoustic Rock     | 27 | 1612                             |        2200000 |
| Alternative Rock  | 16 | Feel Good Inc.                   |      300000000 |
| Dance-punk        |  7 | Drunk Girls                      |         800000 |
| Electronic        | 18 | Harder, Better, Faster, Stronger |      500000000 |
| Experimental Rock |  4 | Dont Eat the Yellow Snow         |         950000 |
| Funk              | 19 | Come Down                        |        9000000 |
| Funk Rock         | 32 | Funky Duck                       |        1200000 |
| Funk/Soul         | 34 | The Waters                       |        1700000 |
| Indie Rock        | 24 | Hot Water                        |        5000000 |
| Jazz              | 12 | So What                          |       30000000 |
| Jazz Fusion       |  3 | Birdland                         |        1800000 |
| Jazz Pop          | 31 | Laputa                           |         980000 |
| Neo-Soul          | 20 | Breathing Underwater             |        2000000 |
| Progressive Rock  | 35 | A los jovenes de ayer            |         760000 |
| Psychedelic Pop   | 11 | The Less I Know the Better       |       80000000 |
| Psychedelic Rock  | 10 | Cellophane                       |        1500000 |
| Rock              |  5 | Here Comes The Sun               |     1000000000 |
| Synthpop          | 29 | DARE                             |        4300000 |
| Trip Hop          | 26 | Veridis Quo                      |         300000 |
+-------------------+----+----------------------------------+----------------+
19 rows in set (0.018 sec)


-- Borrar las canciones de menos de 1000 reproducciones y más de un mes de lanzamiento

-- Utilidad: Permite limpiar del catalogo canciones poco escuchadas que ya llevan tiempo publicadas.

DELIMITER //
CREATE PROCEDURE borrarCancionesNoEscuchadas()
BEGIN

    DELETE FROM canciones WHERE reproducciones < 1000 AND DATEDIFF(CURRENT_DATE, fecha_lanz) > 30;

END //
DELIMITER ;


INSERT INTO canciones VALUES
    (97, 1, 120, "CancionPrueba1", '00:06:07', 'Rock', '2025-09-20'),
    (98, 1, 120, "CancionPrueba2", '00:06:07', 'Rock', '2025-08-20'),
    (99, 1, 1200, "CancionPrueba3", '00:06:07', 'Rock', '2025-09-20');
Query OK, 3 rows affected (0.002 sec)

SELECT * FROM canciones ORDER BY id DESC LIMIT 3;
+----+----------+----------------+----------------+----------+--------+------------+
| Id | Id_Album | Reproducciones | Titulo         | Duracion | Genero | Fecha_Lanz |
+----+----------+----------------+----------------+----------+--------+------------+
| 99 |        1 |           1200 | CancionPrueba3 | 00:06:07 | Rock   | 2025-09-20 |
| 98 |        1 |           120  | CancionPrueba2 | 00:06:07 | Rock   | 2025-08-20 |
| 97 |        1 |           120  | CancionPrueba1 | 00:06:07 | Rock   | 2025-09-20 |
+----+----------+----------------+----------------+----------+--------+------------+
3 rows in set (0.001 sec)

CALL borrarCancionesNoEscuchadas;
Query OK, 1 row affected (0.002 sec)

SELECT * FROM canciones ORDER BY id DESC LIMIT 3;
+----+----------+----------------+-----------------------+----------+------------------+------------+
| Id | Id_Album | Reproducciones | Titulo                | Duracion | Genero           | Fecha_Lanz |
+----+----------+----------------+-----------------------+----------+------------------+------------+
| 99 |        1 |           1200 | CancionPrueba3        | 00:06:07 | Rock             | 2025-09-20 |
| 97 |        1 |            120 | CancionPrueba1        | 00:06:07 | Rock             | 2025-09-20 |
| 35 |        1 |         760000 | A los jovenes de ayer | 00:06:53 | Progressive Rock | 1980-05-10 |
+----+----------+----------------+-----------------------+----------+------------------+------------+
3 rows in set (0.000 sec)


-- Funciones Almacenadas

--Funcion: obtener cantidad de playlist por usuario

-- Utilidad: Permite conocer cuantas listas de reproduccion tiene un usuario especifico.

DELIMITER //

CREATE FUNCTION CantidadPlaylistsUsuario(pEmail VARCHAR(30))
RETURNS VARCHAR(100)
BEGIN
    DECLARE usuario_existe BOOLEAN;
    DECLARE total INT;

    SET usuario_existe = EXISTS (SELECT * FROM usuarios WHERE email = pEmail);

    IF NOT usuario_existe THEN
        RETURN CONCAT('Error: No existe un usuario con el email ', pEmail);
    END IF;

    SELECT COUNT(*) INTO total
    FROM Playlists
    WHERE Email_user = pEmail;

    RETURN CONCAT('Total de playlists: ', total);
END //

DELIMITER ;

SELECT CantidadPlaylistsUsuario('juanp123@gmail.com') AS PlaylistsDeJuan;
+-----------------------+
| PlaylistsDeJuan       |
+-----------------------+
| Total de playlists: 1 |
+-----------------------+
1 row in set (0.002 sec)

--Verificamos la validacion de datos
select cantidadplaylistsusuario('matizur123@gmail.com');
+---------------------------------------------------------------+
| cantidadplaylistsusuario('matizur123@gmail.com')              |
+---------------------------------------------------------------+
| Error: No existe un usuario con el email matizur123@gmail.com |
+---------------------------------------------------------------+
1 row in set (0.004 sec)


-- Calcular la cantidad de años desde que salió un álbum:

-- Utilidad: Devuelve la antiguedad de un album, ideal para reportes o estadisticas de catalogo.

DELIMITER //

CREATE FUNCTION AniosDesdeLanzamiento(fecha DATE) RETURNS INT
BEGIN
    DECLARE anios INT;
    SET anios = YEAR(CURDATE()) - YEAR(fecha);
    RETURN anios;
END //

DELIMITER ;

SELECT Nombre, AniosDesdeLanzamiento(Fecha_Lanz) AS Antiguedad
FROM albumes;
+----------------------------------------+------------+
| Nombre                                 | Antiguedad |
+----------------------------------------+------------+
| Bicicleta                              |         45 |
| Clics Modernos                         |         42 |
| Heavy Weather                          |         48 |
| Apostrophe                             |         51 |
| Abbey Road                             |         56 |
| Their Satanic Majesties Second Request |         29 |
| This Is Happening                      |         15 |
| Letter From Home                       |         43 |
| Thrill of the Arts                     |         10 |
| Im In Your Mind                        |         11 |
| Currents                               |         10 |
| Kind of Blue                           |         66 |
| Spinetta y los Socios del Desierto     |         28 |
| El Amor Despu?s del Amor               |         33 |
| We Like It Here                        |         11 |
| Demon Days                             |         20 |
| Canci?n Animal                         |         35 |
| Discovery                              |         24 |
| Malibu                                 |          9 |
| Choose Your Weapon                     |         10 |
+----------------------------------------+------------+



-- Vistas

-- 1)Crear una vista para mostrar aquellos planes que hayan terminado, y a su vez los dias que pasaron desde su caducamiento

-- Utilidad: Permite ver facilmente que planes ya expiraron y hace cuanto tiempo, util para gestionar
-- los planes de cada familia de manera correcta.

CREATE VIEW planesTerminados AS SELECT f.Id AS 'ID Familia', f.Id_Plan AS 'ID Plan', p.Nombre AS 'Plan', 
p.Costo_Mes, DATEDIFF(Curdate(), Fin_Plan) AS 'Dias que pasaron' FROM Familias f INNER JOIN Planes p ON p.Id=f.Id_plan WHERE DATEDIFF(Curdate(), Fin_Plan) >= 0;

select * from planesTerminados;
+------------+---------+------------+-----------+------------------+
| ID Familia | ID Plan | Plan       | Costo_Mes | Dias que pasaron |
+------------+---------+------------+-----------+------------------+
|          1 |       3 | Familiar   |     15.99 |              662 |
|          2 |       3 | Familiar   |     15.99 |              269 |
|          3 |       2 | Duo        |     12.99 |              437 |
|          4 |       1 | Individual |      9.99 |              170 |
|          5 |       4 | Estudiante |      4.99 |             1092 |
|          6 |       3 | Familiar   |     15.99 |              514 |
|          7 |       2 | Duo        |     12.99 |              484 |
|          9 |       4 | Estudiante |      4.99 |               47 |
+------------+---------+------------+-----------+------------------+
8 rows in set (0.001 sec)


-- Mostrar la cantidad de canciones por género. Puede ser útil para ver los géneros más escuchados de la app.

-- Utilidad: Esta vista puede ser util para analizar cuales son los generos 
-- con mayor presencia en la aplicacion o los mas escuchados.

CREATE VIEW cancionesPorGenero AS SELECT genero AS "Genero", COUNT(genero) AS "Cantidad de canciones" FROM canciones GROUP BY genero ORDER bY COUNT(genero) DESC;
Query OK, 0 rows affected (0.004 sec)


SELECT * FROM cancionesPorGenero;
+-------------------+-----------------------+
| Genero            | Cantidad de canciones |
+-------------------+-----------------------+
| Rock              |                     6 |
| Jazz              |                     3 |
| Indie Rock        |                     3 |
| Progressive Rock  |                     2 |
| Psychedelic Pop   |                     2 |
| Synthpop          |                     2 |
| Psychedelic Rock  |                     2 |
| Alternative Rock  |                     2 |
| Jazz Fusion       |                     2 |
| Funk              |                     2 |
| Jazz Pop          |                     1 |
| Dance-punk        |                     1 |
| Electronic        |                     1 |
| Trip Hop          |                     1 |
| Experimental Rock |                     1 |
| Funk Rock         |                     1 |
| Neo-Soul          |                     1 |
| Acoustic Rock     |                     1 |
| Funk/Soul         |                     1 |
+-------------------+-----------------------+
19 rows in set (0.001 sec)




-- Triggers


-- Cuando se agrega alguna canción a alguna playlist la duración de esta misma se incrementa, al igual
-- que su contenido.

-- Utilidad: Permite de manera optima manipular la duracion y cantidad de canciones una vez se haya agregado
-- alguna cancion a determinado playlist.

DELIMITER //

CREATE TRIGGER duracionPlaylist AFTER INSERT ON Playlists_Canciones
FOR EACH ROW
BEGIN 

    UPDATE Playlists p INNER JOIN Canciones c ON p.Id=NEW.Id_Playlist AND NEW.Id_Cancion=c.Id SET p.Duracion = ADDTIME(p.Duracion, c.Duracion);

    UPDATE Playlists p INNER JOIN Canciones c ON p.Id=NEW.Id_Playlist AND NEW.Id_Cancion=c.Id SET p.Cantidad = p.Cantidad + 1;

END
//

DELIMITER;

select id, titulo, duracion from canciones;
+----+----------------------------------+----------+
| id | titulo                           | duracion |
+----+----------------------------------+----------+
|  1 | Desarma y Sangra                 | 00:04:55 |
|  2 | Demoliendo Hoteles               | 00:03:28 |
|  3 | Birdland                         | 00:05:58 |
|  4 | Dont Eat the Yellow Snow         | 00:03:20 |
|  5 | Here Comes The Sun               | 00:03:05 |
|  6 | Anemone                          | 00:05:12 |
|  7 | Drunk Girls                      | 00:03:57 |
|  8 | Have you heard                   | 00:05:38 |
|  9 | Back Pocket                      | 00:03:52 |
| 10 | Cellophane                       | 00:04:16 |
| 11 | The Less I Know the Better       | 00:03:36 |
| 12 | So What                          | 00:09:22 |
| 13 | Cheques                          | 00:04:12 |
| 14 | 11 y 6                           | 00:04:55 |
| 15 | What About Me?                   | 00:07:00 |
| 16 | Feel Good Inc.                   | 00:03:42 |
| 17 | De Musica Ligera                 | 00:03:32 |
| 18 | Harder, Better, Faster, Stronger | 00:03:45 |
| 19 | Come Down                        | 00:03:22 |
| 20 | Breathing Underwater             | 00:05:44 |
| 21 | Come Together                    | 00:04:20 |
| 22 | Freddie Freeloader               | 00:09:46 |
| 23 | Eventually                       | 00:05:19 |
| 24 | Hot Water                        | 00:03:47 |
| 25 | Yes Im Changing                  | 00:04:30 |
| 26 | Veridis Quo                      | 00:05:45 |
| 27 | 1612                             | 00:02:56 |
| 28 | El Manana                        | 00:03:50 |
| 29 | DARE                             | 00:04:04 |
| 30 | By Fire                          | 00:05:00 |
| 31 | Laputa                           | 00:03:18 |
| 32 | Funky Duck                       | 00:03:06 |
| 33 | Am I In Heaven?                  | 00:07:00 |
| 34 | The Waters                       | 00:05:26 |
| 35 | A los jovenes de ayer            | 00:06:53 |
+----+----------------------------------+----------+
35 rows in set (0.000 sec)


select * from playlists;
+----+-----------------------+----------------------+----------+----------+
| Id | Email_user            | Nombre               | Duracion | Cantidad |
+----+-----------------------+----------------------+----------+----------+
|  1 | juanp123@gmail.com    | Rock Argentino       | 01:15:00 |       18 |
|  2 | mariag456@gmail.com   | Jazz Fusion          | 00:50:00 |       12 |
|  3 | carlosd789@gmail.com  | Experimental & Zappa | 01:05:00 |       14 |
|  4 | luciaf321@gmail.com   | Beatles Classics     | 01:10:00 |       16 |
|  5 | pedrom654@gmail.com   | Psych & Garage       | 00:55:00 |       11 |
|  6 | sofiar987@gmail.com   | Funk Essentials      | 00:45:00 |       10 |
|  7 | andresl159@gmail.com  | Dance / Indie        | 01:00:00 |       12 |
|  8 | valeriat753@gmail.com | Guitar Jazz          | 00:48:00 |        9 |
|  9 | diegoc852@gmail.com   | Tight Grooves        | 00:40:00 |        8 |
| 10 | camilar951@gmail.com  | Psychedelic Drive    | 01:02:00 |       13 |
| 11 | nicolasv357@gmail.com | Indie Dreams         | 00:58:00 |       10 |
| 12 | laurar258@gmail.com   | Jazz Nights          | 01:12:00 |       14 |
| 13 | fedes456@gmail.com    | Rock Alternativo     | 01:05:00 |       13 |
| 14 | anam147@gmail.com     | Soul Vibes           | 00:50:00 |        9 |
| 15 | ricardop369@gmail.com | Electronica Total    | 01:00:00 |       12 |
| 16 | julianao741@gmail.com | Clasicos del Pop     | 00:55:00 |       11 |
+----+-----------------------+----------------------+----------+----------+
16 rows in set (0.000 sec)

-- Inserto una nueva cancion a una playlist
insert into playlists_canciones(id_playlist, id_cancion) values (1,35);
Query OK, 1 row affected (0.007 sec)

-- Verifico el ultimo insert de la tabla playlists_canciones
select * from playlists_canciones where id=(select max(id) from playlists_canciones);
+----+-------------+------------+
| Id | Id_Playlist | Id_Cancion |
+----+-------------+------------+
| 41 |           1 |         35 |
+----+-------------+------------+
1 row in set (0.000 sec)


-- Me fijo si se incremento la duracion de la playlist con id 1
select * from playlists;
+----+-----------------------+----------------------+----------+----------+
| Id | Email_user            | Nombre               | Duracion | Cantidad |
+----+-----------------------+----------------------+----------+----------+
|  1 | juanp123@gmail.com    | Rock Argentino       | 01:21:53 |       19 |
|  2 | mariag456@gmail.com   | Jazz Fusion          | 00:50:00 |       12 |
|  3 | carlosd789@gmail.com  | Experimental & Zappa | 01:05:00 |       14 |
|  4 | luciaf321@gmail.com   | Beatles Classics     | 01:10:00 |       16 |
|  5 | pedrom654@gmail.com   | Psych & Garage       | 00:55:00 |       11 |
|  6 | sofiar987@gmail.com   | Funk Essentials      | 00:45:00 |       10 |
|  7 | andresl159@gmail.com  | Dance / Indie        | 01:00:00 |       12 |
|  8 | valeriat753@gmail.com | Guitar Jazz          | 00:48:00 |        9 |
|  9 | diegoc852@gmail.com   | Tight Grooves        | 00:40:00 |        8 |
| 10 | camilar951@gmail.com  | Psychedelic Drive    | 01:02:00 |       13 |
| 11 | nicolasv357@gmail.com | Indie Dreams         | 00:58:00 |       10 |
| 12 | laurar258@gmail.com   | Jazz Nights          | 01:12:00 |       14 |
| 13 | fedes456@gmail.com    | Rock Alternativo     | 01:05:00 |       13 |
| 14 | anam147@gmail.com     | Soul Vibes           | 00:50:00 |        9 |
| 15 | ricardop369@gmail.com | Electronica Total    | 01:00:00 |       12 |
| 16 | julianao741@gmail.com | Clasicos del Pop     | 00:55:00 |       11 |
+----+-----------------------+----------------------+----------+----------+
16 rows in set (0.000 sec)


-- Cuando a una familia se le termina un plan, borrar las fechas de inicio y fin de la tabla

-- Utlidad: Es util para gestionar los planes de forma efectiva y tener una nocion concreta de aquellos
-- planes que ya han vencido y poder actualizar la base de datos sin que quede desactualizado.

DELIMITER //

CREATE TRIGGER actualizarFechaPlan
BEFORE UPDATE ON Familias
FOR EACH ROW
BEGIN
    IF NEW.Id_Plan IS NULL THEN
        SET NEW.Inicio_Plan = NULL;
        SET NEW.Fin_Plan = NULL;
    END IF;
END //

DELIMITER ;


SELECT * FROM familias;
+----+---------+----------+-------------+------------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan   | Cant_Usuarios |
+----+---------+----------+-------------+------------+---------------+
|  1 |       3 |      201 | 2024-01-01  | 2024-01-05 |             4 |
|  2 |       3 |      202 | 2024-02-01  | 2025-02-01 |             5 |
|  3 |       2 |      203 | 2024-03-01  | 2024-08-17 |             2 |
|  4 |       1 |      204 | 2024-04-01  | 2025-05-11 |             1 |
|  5 |       4 |      205 | 2022-10-01  | 2022-11-01 |             1 |
|  6 |       3 |      206 | 2023-06-01  | 2024-06-01 |             6 |
|  7 |       2 |      207 | 2023-07-01  | 2024-07-01 |             2 |
|  8 |       1 |      208 | 2025-08-01  | 2025-12-12 |             1 |
|  9 |       4 |      209 | 2025-04-01  | 2025-09-11 |             1 |
| 10 |       3 |      210 | 2025-07-01  | 2026-03-09 |             3 |
+----+---------+----------+-------------+------------+---------------+
10 rows in set (0.002 sec)

UPDATE Familias SET Id_Plan = NULL WHERE Id = 1;
Query OK, 1 row affected (0.009 sec)
Rows matched: 1  Changed: 1  Warnings: 0

SELECT * FROM familias;
+----+---------+----------+-------------+------------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan   | Cant_Usuarios |
+----+---------+----------+-------------+------------+---------------+
|  1 |    NULL |      201 | 2024-01-01  | 2024-01-05 |             4 |
|  2 |       3 |      202 | 2024-02-01  | 2025-02-01 |             5 |
|  3 |       2 |      203 | 2024-03-01  | 2024-08-17 |             2 |
|  4 |       1 |      204 | 2024-04-01  | 2025-05-11 |             1 |
|  5 |       4 |      205 | 2022-10-01  | 2022-11-01 |             1 |
|  6 |       3 |      206 | 2023-06-01  | 2024-06-01 |             6 |
|  7 |       2 |      207 | 2023-07-01  | 2024-07-01 |             2 |
|  8 |       1 |      208 | 2025-08-01  | 2025-12-12 |             1 |
|  9 |       4 |      209 | 2025-04-01  | 2025-09-11 |             1 |
| 10 |       3 |      210 | 2025-07-01  | 2026-03-09 |             3 |
+----+---------+----------+-------------+------------+---------------+
10 rows in set (0.000 sec)

-- Creo el trigger

UPDATE Familias SET Id_Plan = NULL WHERE Id = 2;
Query OK, 1 row affected (0.024 sec)
Rows matched: 1  Changed: 1  Warnings: 0

SELECT * FROM familias;
+----+---------+----------+-------------+------------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan   | Cant_Usuarios |
+----+---------+----------+-------------+------------+---------------+
|  1 |    NULL |      201 | 2024-01-01  | 2024-01-05 |             4 |
|  2 |    NULL |      202 | NULL        | NULL       |             5 |
|  3 |       2 |      203 | 2024-03-01  | 2024-08-17 |             2 |
|  4 |       1 |      204 | 2024-04-01  | 2025-05-11 |             1 |
|  5 |       4 |      205 | 2022-10-01  | 2022-11-01 |             1 |
|  6 |       3 |      206 | 2023-06-01  | 2024-06-01 |             6 |
|  7 |       2 |      207 | 2023-07-01  | 2024-07-01 |             2 |
|  8 |       1 |      208 | 2025-08-01  | 2025-12-12 |             1 |
|  9 |       4 |      209 | 2025-04-01  | 2025-09-11 |             1 |
| 10 |       3 |      210 | 2025-07-01  | 2026-03-09 |             3 |
+----+---------+----------+-------------+------------+---------------+
10 rows in set (0.000 sec)


-- V) Usuarios y privilegios

-- Crear un usuario que se encarge de manejar las playlists de los usuarios, sumado a los episodios.

CREATE USER 'gestorPlaylists'@'localhost' IDENTIFIED BY 'PL12345';
Query OK, 0 rows affected (0.004 sec)


-- Aca se le otorga permisos correspondientes a las tablas relacionadas con las playlists,
-- estos permisos se les fueron otorgados con el fin de manipular nuevas y ya existenes playlists
-- y ponerel canciones o episodios.
GRANT SELECT, INSERT ON spotify.Playlists TO 'gestorPlaylists'@'localhost';
Query OK, 0 rows affected (0.002 sec)

GRANT SELECT, INSERT ON spotify.Episodios TO 'gestorPlaylists'@'localhost';
Query OK, 0 rows affected (0.002 sec)

GRANT SELECT, INSERT, DELETE ON spotify.Playlists_Canciones TO 'gestorPlaylists'@'localhost';
Query OK, 0 rows affected (0.002 sec)

GRANT SELECT, INSERT, DELETE ON spotify.Playlists_Episodios TO 'gestorPlaylists'@'localhost';
Query OK, 0 rows affected (0.002 sec)

FLUSH PRIVILEGES;
Query OK, 0 rows affected (0.000 sec)

SHOW GRANTS FOR 'gestorPlaylists'@'localhost';
+------------------------------------------------------------------------------------------------------------------------+
| Grants for gestorPlaylists@localhost                                                                                   |
+------------------------------------------------------------------------------------------------------------------------+
| GRANT USAGE ON *.* TO `gestorPlaylists`@`localhost` IDENTIFIED BY PASSWORD '*FE2436258842CDCF45D945CB642A5CE4370CBB19' |
| GRANT SELECT, INSERT, DELETE ON `spotify`.`playlists_episodios` TO `gestorPlaylists`@`localhost`                       |
| GRANT SELECT, INSERT ON `spotify`.`playlists` TO `gestorPlaylists`@`localhost`                                         |
| GRANT SELECT, INSERT ON `spotify`.`episodios` TO `gestorPlaylists`@`localhost`                                         |
| GRANT SELECT, INSERT, DELETE ON `spotify`.`playlists_canciones` TO `gestorPlaylists`@`localhost`                       |
+------------------------------------------------------------------------------------------------------------------------+
5 rows in set (0.000 sec)

-- (Ejemplo de uso)

-- Ingreso al usuario:

# mysql -u gestorPlaylists -p
Enter password: PL12345

 select user();
+---------------------------+
| user()                    |
+---------------------------+
| gestorPlaylists@localhost |
+---------------------------+
1 row in set (0.054 sec)

-- Vamos a la base de datos
use spotify;
Database changed


-- Creamos una playlist y le ponemos una cancion
insert into playlists(Email_user, nombre, duracion, cantidad) values("paulac369@gmail.com", "Canciones Random", '00:30:00', 5);
Query OK, 1 row affected (0.113 sec)

insert into playlists_canciones(id_playlist, id_cancion) values(17, 14);
Query OK, 1 row affected (0.178 sec)

select * from playlists;
+----+-----------------------+----------------------+----------+----------+
| Id | Email_user            | Nombre               | Duracion | Cantidad |
+----+-----------------------+----------------------+----------+----------+
|  1 | juanp123@gmail.com    | Rock Argentino       | 01:15:00 |       18 |
|  2 | mariag456@gmail.com   | Jazz Fusion          | 00:50:00 |       12 |
|  3 | carlosd789@gmail.com  | Experimental & Zappa | 01:05:00 |       14 |
|  4 | luciaf321@gmail.com   | Beatles Classics     | 01:10:00 |       16 |
|  5 | pedrom654@gmail.com   | Psych & Garage       | 00:55:00 |       11 |
|  6 | sofiar987@gmail.com   | Funk Essentials      | 00:45:00 |       10 |
|  7 | andresl159@gmail.com  | Dance / Indie        | 01:00:00 |       12 |
|  8 | valeriat753@gmail.com | Guitar Jazz          | 00:48:00 |        9 |
|  9 | diegoc852@gmail.com   | Tight Grooves        | 00:40:00 |        8 |
| 10 | camilar951@gmail.com  | Psychedelic Drive    | 01:02:00 |       13 |
| 11 | nicolasv357@gmail.com | Indie Dreams         | 00:58:00 |       10 |
| 12 | laurar258@gmail.com   | Jazz Nights          | 01:12:00 |       14 |
| 13 | fedes456@gmail.com    | Rock Alternativo     | 01:05:00 |       13 |
| 14 | anam147@gmail.com     | Soul Vibes           | 00:50:00 |        9 |
| 15 | ricardop369@gmail.com | Electronica Total    | 01:00:00 |       12 |
| 16 | julianao741@gmail.com | Clasicos del Pop     | 00:55:00 |       11 |
| 17 | paulac369@gmail.com   | Canciones Random     | 00:30:00 |        5 |
+----+-----------------------+----------------------+----------+----------+
17 rows in set (0.031 sec)



select * from playlists_canciones where id in (select max(id) from playlists_canciones);
+----+-------------+------------+
| Id | Id_Playlist | Id_Cancion |
+----+-------------+------------+
| 41 |          17 |         14 |
+----+-------------+------------+
1 row in set (0.122 sec)

-- Comprobamos que no puede hacer el usuario.
delete from playlists where id=17;
DELETE command denied to user 'gestorPlaylists'@'localhost' for table `spotify`.`playlists`





-- 2)Crear un usuario que pueda insertar y manejar las canciones / albumes.

CREATE USER 'gestorCanciones'@'localhost' IDENTIFIED BY 'loWdj9999';
Query OK, 0 rows affected (0.003 sec)


-- Se le otorgan los permisos correspondientes a todo lo relacionado con las canciones y sus albumes,
-- en conjunto con las letras.
GRANT SELECT, INSERT, UPDATE ON spotify.Canciones TO 'gestorCanciones'@'localhost';
Query OK, 0 rows affected (0.001 sec)

GRANT SELECT, INSERT ON spotify.Albumes TO 'gestorCanciones'@'localhost';
Query OK, 0 rows affected (0.001 sec)

GRANT SELECT, INSERT, UPDATE ON spotify.Letras TO 'gestorCanciones'@'localhost';
Query OK, 0 rows affected (0.001 sec)


FLUSH PRIVILEGES;
Query OK, 0 rows affected (0.001 sec)

SHOW GRANTS FOR 'gestorCanciones'@'localhost';

+------------------------------------------------------------------------------------------------------------------------+
| Grants for gestorCanciones@localhost                                                                                   |
+------------------------------------------------------------------------------------------------------------------------+
| GRANT USAGE ON *.* TO `gestorCanciones`@`localhost` IDENTIFIED BY PASSWORD '*C405B874213BEEB3F7D5936A371C67B5AC87FCCC' |
| GRANT SELECT, INSERT ON `spotify`.`albumes` TO `gestorCanciones`@`localhost`                                           |
| GRANT SELECT, INSERT ON `spotify`.`canciones` TO `gestorCanciones`@`localhost`                                         |
+------------------------------------------------------------------------------------------------------------------------+
3 rows in set (0.000 sec)

-- (Ejemplo de uso)

-- Ingreso al usuario

# mysql -u gestorCanciones -p
Enter password: loWdj9999

 select user();
+---------------------------+
| user()                    |
+---------------------------+
| gestorCanciones@localhost |
+---------------------------+
1 row in set (0.054 sec)

-- Vamos a la base de datos
use spotify;
Database changed

-- Comprobamos sus privilegios
update letras set letra = null where idioma like "instrumental";
Query OK, 1 row affected (0.282 sec)
Rows matched: 1  Changed: 1  Warnings: 0

select * from letras where idioma like 'Instrumental';
+----+------------+--------------+-------------------+-------+
| Id | Id_Cancion | Idioma       | Autor             | Letra |
+----+------------+--------------+-------------------+-------+
|  8 |          8 | Instrumental | Pat Metheny Group | NULL  |
+----+------------+--------------+-------------------+-------+
1 row in set (0.022 sec)

-- Comprobamos que privilegios no tiene

update from albumes set Cant_Canciones = Cant_Canciones + 2 where id=1;
UPDATE command denied to user 'gestorCanciones'@'localhost' for table `spotify`.`albumes`


-- 3)Crear un usuario que se encargue de gestionar los planes, tanto asignandolos como revisando su vencimiento.

CREATE USER 'gestorPlanes'@'localhost' IDENTIFIED BY 'ABC987';
Query OK, 0 rows affected (0.019 sec)

-- Se le otorgan permisos de select, insert y update para manipular las tablas familia y planes, 
-- teniendo el deber de revisar los vencimientos de algunso planes (gracias a la vista planesTerminados),
-- y de ese modo actualizar la base de datos gracias al trigger actualizarPlanes
GRANT SELECT, INSERT, UPDATE ON spotify.Familias TO 'gestorPlanes'@'localhost';
Query OK, 0 rows affected (0.010 sec)

GRANT SELECT, INSERT, UPDATE ON spotify.Planes TO 'gestorPlanes'@'localhost';
Query OK, 0 rows affected (0.004 sec)

GRANT SELECT ON spotify.planesTerminados TO 'gestorPlanes'@'localhost';
Query OK, 0 rows affected (0.003 sec)

FLUSH PRIVILEGES;
Query OK, 0 rows affected (0.002 sec)

SHOW GRANTS FOR 'gestorPlanes'@'localhost';
+---------------------------------------------------------------------------------------------------------------------+
| Grants for gestorPlanes@localhost                                                                                   |
+---------------------------------------------------------------------------------------------------------------------+
| GRANT USAGE ON *.* TO `gestorPlanes`@`localhost` IDENTIFIED BY PASSWORD '*76AA44B3E6EDCA24DDA03B8448B1736A3F13283D' |
| GRANT SELECT, INSERT, UPDATE ON `spotify`.`planes` TO `gestorPlanes`@`localhost`                                    |
| GRANT SELECT, INSERT, UPDATE ON `spotify`.`familias` TO `gestorPlanes`@`localhost`                                  |
| GRANT SELECT ON `spotify`.`planesterminados` TO `gestorPlanes`@`localhost`                                          |
+---------------------------------------------------------------------------------------------------------------------+
4 rows in set (0.002 sec)

-- (Ejemplo de uso)

--Ingreso al usuario

# mysql -u gestorPlanes -p
Enter password: ABC987

 select user();
+------------------------+
| user()                 |
+------------------------+
| gestorPlanes@localhost |
+------------------------+
1 row in set (0.054 sec)

-- Ingreso a la base de datos
use spotify;
Database changed


-- Ahora empleo su uso de manera tal que pueda manipular los plazos y planes asignados de las familias
-- con planes vencidos.
select * from planesterminados;
+------------+---------+------------+-----------+------------------+
| ID Familia | ID Plan | Plan       | Costo_Mes | Dias que pasaron |
+------------+---------+------------+-----------+------------------+
|          4 |       1 | Individual |      9.99 |              172 |
|          5 |       4 | Estudiante |      4.99 |             1094 |
|          6 |       3 | Familiar   |     15.99 |              516 |
|          7 |       2 | Duo        |     12.99 |              486 |
|          9 |       4 | Estudiante |      4.99 |               49 |
+------------+---------+------------+-----------+------------------+
5 rows in set (0.115 sec)

update familias set id_plan=null where id between 3 and 7;
Query OK, 4 rows affected (0.478 sec)
Rows matched: 5  Changed: 4  Warnings: 0

select * from familias;
+----+---------+----------+-------------+------------+---------------+
| Id | Id_Plan | Id_Admin | Inicio_Plan | Fin_Plan   | Cant_Usuarios |
+----+---------+----------+-------------+------------+---------------+
|  1 |    NULL |        1 | NULL        | NULL       |             4 |
|  2 |    NULL |        2 | NULL        | NULL       |             5 |
|  3 |    NULL |        3 | NULL        | NULL       |             2 |
|  4 |    NULL |        4 | NULL        | NULL       |             1 |
|  5 |    NULL |        5 | NULL        | NULL       |             1 |
|  6 |    NULL |        6 | NULL        | NULL       |             6 |
|  7 |    NULL |        7 | NULL        | NULL       |             2 |
|  8 |       1 |        8 | 2025-08-01  | 2025-12-12 |             1 |
|  9 |       4 |        9 | 2025-04-01  | 2025-09-11 |             1 |
| 10 |       3 |       10 | 2025-07-01  | 2026-03-09 |             3 |
+----+---------+----------+-------------+------------+---------------+
10 rows in set (0.001 sec)

--Ejemplo de que no puede hacer
delete from familias where id=10;
DELETE command denied to user 'gestorPlanes'@'localhost' for table `spotify`.`familias`







