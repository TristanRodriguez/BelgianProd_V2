-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 02 déc. 2026 à 11:43
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `belgianprod`
--

-- --------------------------------------------------------

--
-- Structure de la table `actor`
--

CREATE TABLE `actor` (
  `id` int(11) NOT NULL,
  `firstname` varchar(60) NOT NULL,
  `lastname` varchar(60) NOT NULL,
  `birth_date` date NOT NULL,
  `sexe` varchar(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `actor`
--

INSERT INTO `actor` (`id`, `firstname`, `lastname`, `birth_date`, `sexe`) VALUES
(1, 'Jacky', 'Chang', '1959-02-18', 'M'),
(2, 'Chris', 'Tucker', '1975-05-09', 'M'),
(3, 'Léonardo', 'Dicaprio', '1972-09-16', 'M'),
(4, 'Nathalie', 'Portman', '1981-09-07', 'F'),
(5, 'Sigourney', 'Weaver', '1949-10-08', 'F'),
(6, 'Mickeal', 'Douglas', '1967-06-18', 'M'),
(7, 'Tom', 'Cruise', '1962-07-03', 'M');

-- --------------------------------------------------------

--
-- Structure de la table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `category`
--

INSERT INTO `category` (`id`, `name`) VALUES
(13, 'Action'),
(14, 'Fantastique'),
(15, 'Science-fiction'),
(16, 'Thriller');

-- --------------------------------------------------------

--
-- Structure de la table `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20261129101020', '2026-11-29 11:11:51', 216);

-- --------------------------------------------------------

--
-- Structure de la table `movie`
--

CREATE TABLE `movie` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `movie`
--

INSERT INTO `movie` (`id`, `title`, `description`, `category_id`) VALUES
(11, 'Avatar', 'En 2154, Jake Sully, un ancien Marine paraplégique, remplace son frère jumeau décédé sur Pandora, une lune luxuriante du système d\'Alpha du Centaure. Grâce au programme Avatar, il projette son esprit dans un corps hybride biologique de Na\'vi pour infiltrer le peuple autochtone et faciliter l\'exploitation d\'un minerai précieux par la RDA. Au contact de Neytiri et des Na\'vi, Jake se rallie à leur cause et mène la résistance contre les forces humaines.', 14),
(12, 'The score', 'The Score (2001), réalisé par Frank Oz, raconte l\'histoire de Nick Wells (Robert De Niro), un cambrioleur chevronné qui accepte un ultime casse avant sa retraite.', 13),
(13, 'Shutter island', 'In 1954, U.S. Marshal Edward Teddy Daniels and his new partner, Chuck Aule, travel to Ashecliffe Hospital on Shutter Island to investigate how patient Rachel Solando—who drowned her three children—vanished from a locked room. ', 16),
(14, 'Star wars', 'Star Wars est une saga de science-fantasy créée par George Lucas en 1977, centrée sur le conflit galactique entre les chevaliers Jedi (liés au côté lumineux de la Force) et les seigneurs Sith (liés au côté obscur). L\'histoire suit notamment l\'ascension, la chute et la rédemption de la famille Skywalker à travers plusieurs époques.', 15),
(15, 'Rush hour', 'Rush Hour is a 1998 action comedy directed by Brett Ratner in which Hong Kong Inspector Lee (Jackie Chan) and loudmouthed LAPD Detective James Carter (Chris Tucker) team up in Los Angeles to rescue the kidnapped daughter of Chinese Consul Solon Han.', 13),
(16, 'Titanic', 'L\'histoire de Jack, un artiste marginale qui réussi par chance à monter dans le bateau Titanic.', 13),
(17, 'Léon', 'Léon, réalisé par Luc Besson, suit l\'alliance improbable entre un tueur à gages solitaire de New York et sa jeune voisine de douze ans après le massacre de la famille de celle-ci', 13),
(18, 'Top gun', 'Le lieutenant Pete « Maverick » Mitchell, pilote de chasse talentueux mais tête brûlée de l\'US Navy, intègre avec son navigateur Nick « Goose » Bradshaw la prestigieuse école Top Gun en Californie. Son style de pilotage risqué l\'oppose à d\'autres élèves, notamment Tom « Iceman » Kazansky, tandis qu\'il entame une relation avec l\'instructrice Charlotte « Charlie » Blackwood. Un grave accident d\'entraînement qui coûte la vie à Goose pousse Maverick à affronter sa culpabilité et ses doutes pour devenir un pilote accompli.\n\nTop Gun: Maverick (2022)\n\nAprès plus de trente ans de service comme pilote d\'essai, le capitaine de vaisseau Pete « Maverick » Mitchell est rappelé à Top Gun pour former un groupe de jeunes diplômés en vue d\'une mission périlleuse. Parmi eux se trouve le lieutenant Bradley « Rooster » Bradshaw, le fils de Goose. Maverick doit composer avec les tensions du passé et les rancœurs de Rooster tout en préparant son équipe à une opération extrême.\nPour un récapitulatif rapide de l\'intrigue et des enjeux de la franchise, voici un résumé vidéo :\n5m\nTop Gun in 5 Minutes\n156 k vues · il y a 4 ans\nYouTube · IGN\nSouhaitez-vous plus de détails sur le casting, les lieux de tournage ou les plateformes de streaming disponibles ?\nLes réponses de l\'IA peuvent contenir des erreurs. En savoir plus\n+ 2\n• \nWikipédia\nTop Gun: Maverick - Wikipédia\nLe film suit le capitaine de vaisseau Pete « Maverick » Mitchell, pilote de chasse de la marine américaine depuis trente ans, qui ...\n• \nCinenode\nSynopsis de l\'éditeur de Top Gun de Tony Scott - Cinenode\nJeune as du pilotage et tête brûlée d\'une école réservée à l\'élite de l\'aéronavale US (\"Top Gun\"), Pete Mitchell, dit \"Maverick\", ...\nTout afficher', 13);

-- --------------------------------------------------------

--
-- Structure de la table `movie_actor`
--

CREATE TABLE `movie_actor` (
  `movie_id` int(11) NOT NULL,
  `actor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `movie_actor`
--

INSERT INTO `movie_actor` (`movie_id`, `actor_id`) VALUES
(11, 5),
(12, 6),
(13, 3),
(14, 4),
(15, 1),
(15, 2),
(16, 3),
(17, 4),
(18, 7);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `actor`
--
ALTER TABLE `actor`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Index pour la table `movie`
--
ALTER TABLE `movie`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_1D5EF26F12469DE2` (`category_id`);

--
-- Index pour la table `movie_actor`
--
ALTER TABLE `movie_actor`
  ADD PRIMARY KEY (`movie_id`,`actor_id`),
  ADD KEY `IDX_3A374C658F93B6FC` (`movie_id`),
  ADD KEY `IDX_3A374C6510DAF24A` (`actor_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `actor`
--
ALTER TABLE `actor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `movie`
--
ALTER TABLE `movie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `movie`
--
ALTER TABLE `movie`
  ADD CONSTRAINT `FK_1D5EF26F12469DE2` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`);

--
-- Contraintes pour la table `movie_actor`
--
ALTER TABLE `movie_actor`
  ADD CONSTRAINT `FK_3A374C6510DAF24A` FOREIGN KEY (`actor_id`) REFERENCES `actor` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_3A374C658F93B6FC` FOREIGN KEY (`movie_id`) REFERENCES `movie` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
