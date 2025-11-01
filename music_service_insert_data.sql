/* ============================================= */
/* НАПОЛНЕНИЕ БАЗЫ ДАННЫХ МУЗЫКАЛЬНОГО СЕРВИСА */
/* ============================================= */

/* Очистка существующих данных */
DELETE FROM compilation_tracks;
DELETE FROM album_artists;
DELETE FROM artist_genres;
DELETE FROM tracks;
DELETE FROM compilations;
DELETE FROM albums;
DELETE FROM artists;
DELETE FROM genres;

/* Сброс последовательностей */
ALTER SEQUENCE genres_genre_id_seq RESTART WITH 1;
ALTER SEQUENCE artists_artist_id_seq RESTART WITH 1;
ALTER SEQUENCE albums_album_id_seq RESTART WITH 1;
ALTER SEQUENCE tracks_track_id_seq RESTART WITH 1;
ALTER SEQUENCE compilations_compilation_id_seq RESTART WITH 1;
ALTER SEQUENCE artist_genres_artist_genre_id_seq RESTART WITH 1;
ALTER SEQUENCE album_artists_album_artist_id_seq RESTART WITH 1;
ALTER SEQUENCE compilation_tracks_compilation_track_id_seq RESTART WITH 1;

/* Добавление жанров */
INSERT INTO genres (name)
VALUES 
    ('Rock'),
    ('Pop'),
    ('Hip Hop'),
    ('Electronic'),
    ('Jazz'),
    ('R&B');

/* Добавление исполнителей */
INSERT INTO artists (name, country, formed_year)
VALUES 
    ('The Beatles', 'UK', 1960),
    ('Queen', 'UK', 1970),
    ('Daft Punk', 'France', 1993),
    ('Kendrick Lamar', 'USA', 2004),
    ('Adele', 'UK', 2006),
    ('Billie Eilish', 'USA', 2015),
    ('The Weeknd', 'Canada', 2010),
    ('Coldplay', 'UK', 1996);

/* Добавление альбомов */
INSERT INTO albums (title, release_year)
VALUES 
    ('Abbey Road', 1969),
    ('A Night at the Opera', 1975),
    ('Random Access Memories', 2013),
    ('To Pimp a Butterfly', 2015),
    ('25', 2015),
    ('When We All Fall Asleep', 2019),
    ('After Hours', 2020),
    ('Music of the Spheres', 2021),
    ('Hotline Bling', 2016);

/* Добавление треков */
INSERT INTO tracks (title, duration, track_number, album_id)
VALUES 
    /* Abbey Road (album_id = 1) */
    ('Come Together', 259, 1, 1),
    ('Something', 182, 2, 1),
    ('Here Comes the Sun', 185, 7, 1),
    
    /* A Night at the Opera (album_id = 2) */
    ('Bohemian Rhapsody', 354, 1, 2),
    ('Love of My Life', 221, 9, 2),
    
    /* Random Access Memories (album_id = 3) */
    ('Get Lucky', 369, 6, 3),
    ('Instant Crush', 337, 5, 3),
    
    /* To Pimp a Butterfly (album_id = 4) */
    ('Alright', 307, 7, 4),
    ('These Walls', 307, 4, 4),
    
    /* 25 (album_id = 5) */
    ('Hello', 295, 1, 5),
    ('When We Were Young', 291, 6, 5),
    
    /* When We All Fall Asleep (album_id = 6) */
    ('Bad Guy', 194, 2, 6),
    ('My Strange Addiction', 179, 6, 6),
    
    /* After Hours (album_id = 7) */
    ('Blinding Lights', 200, 3, 7),
    ('In Your Eyes', 237, 9, 7),
    
    /* Music of the Spheres (album_id = 8) */
    ('My Universe', 228, 3, 8),
    ('Coloratura', 600, 10, 8),

    /* Hotline Bling (album_id = 9) */
    ('Hotline Bling', 267, 1, 9),
    ('New Track', 210, 2, 9);

/* Добавление сборников */
INSERT INTO compilations (title, release_year)
VALUES 
    ('Best of 2010s', 2019),
    ('Hits 2020', 2020),
    ('Rock Classics', 2018),
    ('Pop Mix', 2019),
    ('My Favorite Songs', 2021),
    ('Summer Hits 2020', 2020);

/* Связи: исполнители - жанры */
INSERT INTO artist_genres (artist_id, genre_id)
VALUES 
    (1, 1), /* The Beatles - Rock */
    (2, 1), /* Queen - Rock */
    (3, 4), /* Daft Punk - Electronic */
    (4, 3), /* Kendrick Lamar - Hip Hop */
    (5, 2), /* Adele - Pop */
    (5, 6), /* Adele - R&B */
    (6, 2), /* Billie Eilish - Pop */
    (6, 4), /* Billie Eilish - Electronic */
    (7, 2), /* The Weeknd - Pop */
    (7, 6), /* The Weeknd - R&B */
    (8, 1), /* Coldplay - Rock */
    (8, 2); /* Coldplay - Pop */

/* Связи: альбомы - исполнители */
INSERT INTO album_artists (album_id, artist_id)
VALUES 
    (1, 1), /* Abbey Road - The Beatles */
    (2, 2), /* A Night at the Opera - Queen */
    (3, 3), /* Random Access Memories - Daft Punk */
    (4, 4), /* To Pimp a Butterfly - Kendrick Lamar */
    (5, 5), /* 25 - Adele */
    (6, 6), /* When We All Fall Asleep - Billie Eilish */
    (7, 7), /* After Hours - The Weeknd */
    (8, 8), /* Music of the Spheres - Coldplay */
    (9, 7); /* Hotline Bling - The Weeknd */

/* Связи: сборники - треки */
INSERT INTO compilation_tracks (compilation_id, track_id, track_order)
VALUES 
    /* Best of 2010s */
    (1, 6, 1),  /* Get Lucky */
    (1, 8, 2),  /* Alright */
    (1, 10, 3), /* Hello */
    
    /* Hits 2020 */
    (2, 13, 1), /* Blinding Lights */
    (2, 14, 2), /* In Your Eyes */
    
    /* Rock Classics */
    (3, 1, 1),  /* Come Together */
    (3, 4, 2),  /* Bohemian Rhapsody */
    
    /* Pop Mix */
    (4, 10, 1), /* Hello */
    (4, 11, 2), /* Bad Guy */
    
    /* My Favorite Songs */
    (5, 4, 1),  /* Bohemian Rhapsody */
    (5, 6, 2),  /* Get Lucky */
    (5, 10, 3), /* Hello */
    (5, 15, 4), /* My Universe */
    
    /* Summer Hits 2020 */
    (6, 13, 1), /* Blinding Lights */
    (6, 11, 2); /* Bad Guy */

/* Подтверждение успешного выполнения */
SELECT 'Данные успешно добавлены' AS status;