DROP DATABASE IF EXISTS spotify;

CREATE DATABASE spotify;

USE spotify;

CREATE TABLE Artistas (
    Id INT NOT NULL AUTO_INCREMENT,
    Nombre VARCHAR(50) NOT NULL,
    Oyentes_Mensuales INT NOT NULL,
    Descripcion VARCHAR(100) NOT NULL,
    PRIMARY KEY (Id)
);

CREATE TABLE Albumes (
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Artista INT NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Cant_Canciones INT NOT NULL,
    Duracion TIME NOT NULL,
    Fecha_Lanz DATE NOT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Id_Artista) REFERENCES Artistas(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Canciones (
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Album INT NOT NULL,
    Reproducciones INT NOT NULL,
    Titulo VARCHAR(50) NOT NULL,
    Duracion TIME NOT NULL,
    Genero VARCHAR(20) NOT NULL,
    Fecha_Lanz DATE NOT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Id_Album) REFERENCES Albumes(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Letras (
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Cancion INT NOT NULL,
    Idioma VARCHAR(20) NOT NULL,
    Autor VARCHAR(50) NOT NULL,
    Letra TEXT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Id_Cancion) REFERENCES Canciones(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Podcasts (
    Id INT NOT NULL AUTO_INCREMENT,
    Nombre VARCHAR(50) NOT NULL,
    Descripcion VARCHAR(100) NOT NULL,
    PRIMARY KEY (Id)
);

CREATE TABLE Episodios (    
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Podcast INT NOT NULL,
    Descripcion VARCHAR(100) NOT NULL,
    Titulo VARCHAR(30) NOT NULL,
    Fecha_Lanz DATE NOT NULL,
    Reproducciones INT NOT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Id_Podcast) REFERENCES Podcasts(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Planes (
    Id INT NOT NULL AUTO_INCREMENT,
    Limite_Usuarios INT NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Costo_Mes DECIMAL(9,2) NOT NULL,
    PRIMARY KEY (Id)
);

CREATE TABLE Familias (
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Plan INT NULL,
    Id_Admin INT NOT NULL,
    Inicio_Plan DATE NULL,
    Fin_Plan DATE NULL,
    Cant_Usuarios INT NOT NULL,
    PRIMARY KEY (Id)
);

CREATE TABLE Usuarios (
    Email VARCHAR(30) NOT NULL,
    Id_Familia INT NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Pais VARCHAR(60) NOT NULL,
    Contrasenia VARCHAR(30) NOT NULL,
    Es_admin BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (Email),
    FOREIGN KEY (Id_Familia) REFERENCES Familias(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Playlists (
    Id INT NOT NULL AUTO_INCREMENT,
    Email_user VARCHAR(30) NOT NULL,
    Nombre VARCHAR(50) NOT NULL,
    Duracion TIME NOT NULL,
    Cantidad INT NOT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Email_user) REFERENCES Usuarios(Email) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Playlists_Canciones (
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Playlist INT NOT NULL,
    Id_Cancion INT NOT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Id_Playlist) REFERENCES Playlists(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    FOREIGN KEY (Id_Cancion) REFERENCES Canciones(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE Playlists_Episodios (
    Id INT NOT NULL AUTO_INCREMENT,
    Id_Playlist INT NOT NULL,
    Id_Episodio INT NOT NULL,
    PRIMARY KEY (Id),
    FOREIGN KEY (Id_Playlist) REFERENCES Playlists(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    FOREIGN KEY (Id_Episodio) REFERENCES Episodios(Id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);