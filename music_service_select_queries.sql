/* ============================================= */
/* SELECT-ЗАПРОСЫ ДЛЯ МУЗЫКАЛЬНОГО СЕРВИСА */
/* Задания 2, 3, 4 */
/* ============================================= */

/* ==================== */
/* ЗАДАНИЕ 2 */
/* ==================== */

/* 1. Название и продолжительность самого длинного трека */
SELECT title,
       duration
  FROM tracks
 ORDER BY duration DESC
 LIMIT 1;

/* 2. Название треков, продолжительность которых не менее 3,5 минут */
SELECT title,
       duration
  FROM tracks
 WHERE duration >= 210
 ORDER BY duration DESC;

/* 3. Названия сборников, вышедших в период с 2018 по 2020 год включительно */
SELECT title,
       release_year
  FROM compilations
 WHERE release_year BETWEEN 2018 AND 2020
 ORDER BY release_year;

/* 4. Исполнители, чьё имя состоит из одного слова */
SELECT name
  FROM artists
 WHERE name NOT LIKE '% %';

/* 5. Название треков, которые содержат слово «мой» или «my» */
SELECT title
  FROM tracks
 WHERE LOWER(title) LIKE '%мой%'
    OR LOWER(title) LIKE '%my%';


/* ==================== */
/* ЗАДАНИЕ 3 */
/* ==================== */

/* 1. Количество исполнителей в каждом жанре */
SELECT g.name AS genre_name,
       COUNT(ag.artist_id) AS artists_count
  FROM genres AS g
       LEFT JOIN artist_genres AS ag
       ON g.genre_id = ag.genre_id
 GROUP BY g.name
 ORDER BY artists_count DESC;

/* 2. Количество треков, вошедших в альбомы 2019–2020 годов */
SELECT COUNT(t.track_id) AS tracks_count
  FROM tracks AS t
       INNER JOIN albums AS a
       ON t.album_id = a.album_id
 WHERE a.release_year BETWEEN 2019 AND 2020;

/* 3. Средняя продолжительность треков по каждому альбому */
SELECT a.title AS album_title,
       ROUND(AVG(t.duration), 2) AS avg_duration
  FROM albums AS a
       INNER JOIN tracks AS t
       ON a.album_id = t.album_id
 GROUP BY a.title
 ORDER BY avg_duration DESC;

/* 4. Все исполнители, которые не выпустили альбомы в 2020 году */
SELECT ar.name AS artist_name
  FROM artists AS ar
 WHERE ar.artist_id NOT IN (
       SELECT DISTINCT aa.artist_id
         FROM album_artists AS aa
              INNER JOIN albums AS al
              ON aa.album_id = al.album_id
        WHERE al.release_year = 2020
 )
 ORDER BY ar.name;

/* 5. Названия сборников, в которых присутствует конкретный исполнитель (Billie Eilish) */
SELECT c.title AS compilation_title
  FROM compilations AS c
       INNER JOIN compilation_tracks AS ct
       ON c.compilation_id = ct.compilation_id
       
       INNER JOIN tracks AS t
       ON ct.track_id = t.track_id
       
       INNER JOIN albums AS a
       ON t.album_id = a.album_id
       
       INNER JOIN album_artists AS aa
       ON a.album_id = aa.album_id
       
       INNER JOIN artists AS ar
       ON aa.artist_id = ar.artist_id
       
 WHERE ar.name = 'Billie Eilish'
 GROUP BY c.title;


/* ==================== */
/* ЗАДАНИЕ 4 (необязательное) */
/* ==================== */

/* 1. Названия альбомов, в которых присутствуют исполнители более чем одного жанра */
SELECT DISTINCT a.title AS album_title,
       ar.name AS artist_name
  FROM albums AS a
       INNER JOIN album_artists AS aa
       ON a.album_id = aa.album_id
       
       INNER JOIN artists AS ar
       ON aa.artist_id = ar.artist_id
       
       INNER JOIN artist_genres AS ag
       ON ar.artist_id = ag.artist_id
 GROUP BY a.title, ar.name
HAVING COUNT(DISTINCT ag.genre_id) > 1
 ORDER BY album_title;

/* 2. Наименования треков, которые не входят в сборники */
SELECT t.title AS track_title
  FROM tracks AS t
       LEFT JOIN compilation_tracks AS ct
       ON t.track_id = ct.track_id
 WHERE ct.track_id IS NULL
 ORDER BY track_title;

/* 3. Исполнитель или исполнители, написавшие самый короткий по продолжительности трек */
SELECT ar.name AS artist_name,
       t.title AS track_title, 
       t.duration AS duration
  FROM artists AS ar
       INNER JOIN album_artists AS aa
       ON ar.artist_id = aa.artist_id
       
       INNER JOIN albums AS a
       ON aa.album_id = a.album_id
       
       INNER JOIN tracks AS t
       ON a.album_id = t.album_id
 WHERE t.duration = (
       SELECT MIN(duration)
         FROM tracks
 )
 ORDER BY artist_name;

/* 4. Названия альбомов, содержащих наименьшее количество треков */
SELECT a.title AS album_title,
       COUNT(t.track_id) AS tracks_count
  FROM albums AS a
       LEFT JOIN tracks AS t
       ON a.album_id = t.album_id
 GROUP BY a.title
HAVING COUNT(t.track_id) = (
       SELECT COUNT(t2.track_id)
         FROM albums AS a2
              LEFT JOIN tracks AS t2
              ON a2.album_id = t2.album_id
        GROUP BY a2.title
        ORDER BY COUNT(t2.track_id)
        LIMIT 1
 )
 ORDER BY album_title;