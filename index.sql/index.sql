create database blog_prototype ; 
use  blog_prototype ; 
create table utilisateur (
id_utilisateur int primary key auto_increment , 
nom varchar (50) NOT NULL , 
email varchar (90) NOT NULL unique ,
motDepasse  varchar(50) not null 
);
CREATE INDEX idx_utilisateur_email ON utilisateur (email);
create table categorie ( 
 id_categorie int primary key auto_increment , 
 nom varchar (50) not null 
); 
create table article (
id_article int primary	key auto_increment , 
	titre VARCHAR(50) NOT NULL,
    contenu TEXT NOT NULL,
    date_pub DATE NOT NULL,
    status ENUM('publier', 'draft'),
    id_utilisateur INT,
    id_categorie INT,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
 );
 create table commentair (
 idCommentair int auto_increment primary key ,
 Contenu text not null , 
 author varchar (50) not null, 
 datepub date , 
id_utilisateur INT,
    id_article INT,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_article) REFERENCES article(id_article)
);