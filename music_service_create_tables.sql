/* ============================================= */
/* СОЗДАНИЕ СТРУКТУРЫ БАЗЫ ДАННЫХ МУЗЫКАЛЬНОГО СЕРВИСА */
/* ============================================= */

/* Удаление существующих таблиц (если есть) */
DROP TABLE IF EXISTS compilation_tracks CASCADE;
DROP TABLE IF EXISTS album_artists CASCADE;
DROP TABLE IF EXISTS artist_genres CASCADE;
DROP TABLE IF EXISTS tracks CASCADE;
DROP TABLE IF EXISTS compilations CASCADE;
DROP TABLE IF EXISTS albums CASCADE;
DROP TABLE IF EXISTS artists CASCADE;
DROP TABLE IF EXISTS genres CASCADE;

/* Основные таблицы */
CREATE TABLE genres (
    genre_id    SERIAL       PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE artists (
    artist_id    SERIAL       PRIMARY KEY,
    name         VARCHAR(255) NOT NULL,
    country      VARCHAR(100),
    formed_year  INTEGER
);

CREATE TABLE albums (
    album_id      SERIAL       PRIMARY KEY,
    title         VARCHAR(255) NOT NULL,
    release_year  INTEGER      CHECK (release_year >= 1900 AND release_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
    created_at    TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tracks (
    track_id     SERIAL       PRIMARY KEY,
    title        VARCHAR(255) NOT NULL,
    duration     INTEGER      NOT NULL CHECK (duration > 0),
    track_number INTEGER      CHECK (track_number > 0),
    album_id     INTEGER      NOT NULL,
    CONSTRAINT fk_track_album 
        FOREIGN KEY (album_id) REFERENCES albums(album_id) 
        ON DELETE CASCADE
);

CREATE TABLE compilations (
    compilation_id SERIAL       PRIMARY KEY,
    title          VARCHAR(255) NOT NULL,
    release_year   INTEGER      NOT NULL CHECK (release_year >= 1900 AND release_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
    created_at     TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

/* Таблицы связей */
CREATE TABLE artist_genres (
    artist_genre_id SERIAL  PRIMARY KEY,
    artist_id       INTEGER NOT NULL,
    genre_id        INTEGER NOT NULL,
    CONSTRAINT fk_artist_genre_artist 
        FOREIGN KEY (artist_id) REFERENCES artists(artist_id) 
        ON DELETE CASCADE,
    CONSTRAINT fk_artist_genre_genre 
        FOREIGN KEY (genre_id) REFERENCES genres(genre_id) 
        ON DELETE CASCADE,
    CONSTRAINT unique_artist_genre 
        UNIQUE (artist_id, genre_id)
);

CREATE TABLE album_artists (
    album_artist_id SERIAL  PRIMARY KEY,
    album_id        INTEGER NOT NULL,
    artist_id       INTEGER NOT NULL,
    CONSTRAINT fk_album_artist_album 
        FOREIGN KEY (album_id) REFERENCES albums(album_id) 
        ON DELETE CASCADE,
    CONSTRAINT fk_album_artist_artist 
        FOREIGN KEY (artist_id) REFERENCES artists(artist_id) 
        ON DELETE CASCADE,
    CONSTRAINT unique_album_artist 
        UNIQUE (album_id, artist_id)
);

CREATE TABLE compilation_tracks (
    compilation_track_id SERIAL  PRIMARY KEY,
    compilation_id       INTEGER NOT NULL,
    track_id             INTEGER NOT NULL,
    track_order          INTEGER CHECK (track_order > 0),
    CONSTRAINT fk_compilation_track_compilation 
        FOREIGN KEY (compilation_id) REFERENCES compilations(compilation_id) 
        ON DELETE CASCADE,
    CONSTRAINT fk_compilation_track_track 
        FOREIGN KEY (track_id) REFERENCES tracks(track_id) 
        ON DELETE CASCADE,
    CONSTRAINT unique_compilation_track 
        UNIQUE (compilation_id, track_id)
);

/* Индексы для оптимизации */
CREATE INDEX idx_artists_name 
    ON artists (name);

CREATE INDEX idx_albums_title 
    ON albums (title);

CREATE INDEX idx_tracks_title 
    ON tracks (title);

CREATE INDEX idx_tracks_album 
    ON tracks (album_id);

/* Проверка успешного создания */
SELECT 'Структура базы данных успешно создана' AS status;