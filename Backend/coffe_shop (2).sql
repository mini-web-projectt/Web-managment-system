-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : sam. 19 déc. 2026 à 15:49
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
-- Base de données : `coffe_shop`
--

-- --------------------------------------------------------

--
-- Structure de la table `categorie`
--

CREATE TABLE `categorie` (
  `id_categorie` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `categorie`
--

INSERT INTO `categorie` (`id_categorie`, `nom`, `description`) VALUES
(1, 'Hot Drinks', 'Hot beverages'),
(2, 'Cold Drinks', 'Cold beverages'),
(3, 'Ice Cream', 'Ice cream and frozen desserts'),
(4, 'Savory Bites', 'Savory snacks and sandwiches'),
(5, 'Sweet Treats', 'Sweet desserts and pastries'),
(6, 'Traditional', 'Traditional Algerian pastries and sweets');

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `id_commande` int(11) NOT NULL,
  `id_utilisateur` int(11) NOT NULL,
  `date_commande` datetime DEFAULT current_timestamp(),
  `montant_total` int(10) UNSIGNED NOT NULL,
  `statut` enum('Pending','Confirmed','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
  `adresse_livraison` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`id_commande`, `id_utilisateur`, `date_commande`, `montant_total`, `statut`, `adresse_livraison`) VALUES
(1, 1, '2026-12-19 14:31:35', 1330, 'Pending', 'blida'),
(2, 1, '2026-12-19 14:37:53', 500, 'Pending', 'blida');

-- --------------------------------------------------------

--
-- Structure de la table `detail_commande`
--

CREATE TABLE `detail_commande` (
  `id_detail` int(11) NOT NULL,
  `id_commande` int(11) NOT NULL,
  `id_produit` int(11) DEFAULT NULL,
  `nom_produit` varchar(100) NOT NULL,
  `image_produit` varchar(255) DEFAULT NULL,
  `quantite` int(10) UNSIGNED NOT NULL,
  `prix_unitaire` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `detail_commande`
--

INSERT INTO `detail_commande` (`id_detail`, `id_commande`, `id_produit`, `nom_produit`, `image_produit`, `quantite`, `prix_unitaire`) VALUES
(1, 1, 4, 'Hot Chocolate', 'hot-drinks/hot chocolate.jpg', 1, 250),
(2, 1, 1, 'Cappuccino', 'hot-drinks/Cappuccino.jpg', 1, 250),
(3, 1, 22, 'Bruschetta', 'savory-bites/Bruschetta.jpeg', 1, 250),
(4, 1, 28, 'Turkey & Cheese Croissant', 'savory-bites/Turkey & Cheese Croissant.jpeg', 1, 280),
(5, 2, 12, 'Iced Tea', 'cold-drinks/Iced tea.jpg', 1, 200);

-- --------------------------------------------------------

--
-- Structure de la table `produit`
--

CREATE TABLE `produit` (
  `id_produit` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `prix` int(10) UNSIGNED NOT NULL,
  `stock` int(10) UNSIGNED DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `id_categorie` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `produit`
--

INSERT INTO `produit` (`id_produit`, `nom`, `description`, `prix`, `stock`, `image`, `id_categorie`) VALUES
(1, 'Cappuccino', NULL, 250, 14, 'hot-drinks/Cappuccino.jpg', 1),
(2, 'Chai Latte', NULL, 280, 10, 'hot-drinks/Chai latte.jpg', 1),
(3, 'Espresso', NULL, 180, 20, 'hot-drinks/Espresso.jpg', 1),
(4, 'Hot Chocolate', NULL, 250, 11, 'hot-drinks/hot chocolate.jpg', 1),
(5, 'Macchiato', NULL, 230, 14, 'hot-drinks/Macchiato.jpg', 1),
(6, 'Matcha Latte', NULL, 300, 8, 'hot-drinks/Matcha latte.jpg', 1),
(7, 'Tea', NULL, 150, 25, 'hot-drinks/tea.jpg', 1),
(8, 'Frappuccino', NULL, 300, 10, 'cold-drinks/Frappuccino.jpg', 2),
(9, 'Fresh Juice', NULL, 250, 15, 'cold-drinks/Fresh juice.jpg', 2),
(10, 'Iced Coffee', NULL, 230, 18, 'cold-drinks/Iced coffee.jpg', 2),
(11, 'Iced Latte', NULL, 260, 12, 'cold-drinks/Iced latte.jpg', 2),
(12, 'Iced Tea', NULL, 200, 19, 'cold-drinks/Iced tea.jpg', 2),
(13, 'Lemonade', NULL, 250, 16, 'cold-drinks/Lemonade.jpg', 2),
(14, 'Milkshake', NULL, 300, 10, NULL, 2),
(15, 'Mojito', NULL, 280, 14, 'cold-drinks/Mojito.jpg', 2),
(16, 'Smoothie', NULL, 300, 9, NULL, 2),
(17, 'Fried Ice Cream', NULL, 300, 10, 'glaces/Fried Ice Cream.jpg', 3),
(18, 'Ice Cream Cones', NULL, 200, 20, NULL, 3),
(19, 'Ice Cream Cups', NULL, 230, 18, NULL, 3),
(20, 'Mochi Ice Cream', NULL, 280, 12, NULL, 3),
(21, 'Sausage Roll', NULL, 200, 15, 'savory-bites/Sausage Roll.jpg', 4),
(22, 'Bruschetta', NULL, 250, 11, 'savory-bites/Bruschetta.jpeg', 4),
(23, 'Avocado Toast', NULL, 330, 10, 'savory-bites/Avocado Toast.jpeg', 4),
(24, 'Cheese Croissant', NULL, 200, 18, 'savory-bites/Cheese Croissant.jpg', 4),
(25, 'Chicken & Mushroom Quiche', NULL, 300, 8, 'savory-bites/Chicken & Mushroom Quiche.jpeg', 4),
(26, 'Mini Quiche', NULL, 180, 20, 'savory-bites/Mini Quiche.jpeg', 4),
(27, 'Spinach & Cheese Pastry', NULL, 230, 14, 'savory-bites/Spinach & Cheese Pastry.jpeg', 4),
(28, 'Turkey & Cheese Croissant', NULL, 280, 9, 'savory-bites/Turkey & Cheese Croissant.jpeg', 4),
(29, 'Turkey Sandwich', NULL, 330, 10, 'savory-bites/Turkey Sandwich.jpeg', 4),
(30, 'Brownie', NULL, 200, 15, 'sweet-treats/Brownie.jpg', 5),
(31, 'Cheesecake', NULL, 300, 10, NULL, 5),
(32, 'Chocolate Fondant', NULL, 300, 10, 'sweet-treats/Chocolate Fondant.jpg', 5),
(33, 'Chocolate Soufflé', NULL, 330, 8, 'sweet-treats/Chocolate Soufflé.jpg', 5),
(34, 'Cinnamon Roll', NULL, 230, 14, 'sweet-treats/Cinnamon roll.jpg', 5),
(35, 'Cookies', NULL, 150, 25, 'sweet-treats/Cookies.jpg', 5),
(36, 'Crêpe', NULL, 250, 15, NULL, 5),
(37, 'Croissant', NULL, 130, 20, 'sweet-treats/Croissant.jpg', 5),
(38, 'Cupcake', NULL, 180, 18, NULL, 5),
(39, 'Donut', NULL, 150, 20, NULL, 5),
(40, 'Éclair', NULL, 200, 12, 'sweet-treats/Éclair.jpg', 5),
(41, 'French Toast', NULL, 300, 10, 'sweet-treats/French Toast.jpg', 5),
(42, 'Macaron', NULL, 130, 30, 'sweet-treats/Macaron.jpg', 5),
(43, 'Mille-feuille', NULL, 250, 9, 'sweet-treats/Mille-feuille.jpg', 5),
(44, 'Muffin', NULL, 180, 16, 'sweet-treats/Muffin.jpg', 5),
(45, 'Pain au Chocolat', NULL, 150, 18, 'sweet-treats/Pain au chocolat.jpg', 5),
(46, 'Pancakes', NULL, 300, 12, NULL, 5),
(47, 'San Sebastian', NULL, 330, 8, 'sweet-treats/San Sebastian.jpg', 5),
(48, 'Tarte', NULL, 250, 10, 'sweet-treats/Tarte.jpg', 5),
(49, 'Fruit Tart', NULL, 280, 10, 'sweet-treats/Tartes aux fruits.jpg', 5),
(50, 'Tiramisu', NULL, 280, 12, 'sweet-treats/tiramisu.jpg', 5),
(51, 'Waffle', NULL, 300, 12, NULL, 5),
(52, 'Arayech', NULL, 150, 20, 'traditionnelle/Arayech.jpeg', 6),
(53, 'Baghrir', NULL, 150, 20, 'traditionnelle/Baghrir.jpeg', 6),
(54, 'Baklawa', NULL, 180, 25, 'traditionnelle/Baklawa.jpeg', 6),
(55, 'Croquet Algérien', NULL, 130, 20, 'traditionnelle/Croquet algérien.jpeg', 6),
(56, 'Dziriette', NULL, 180, 15, 'traditionnelle/Dziriette.jpeg', 6),
(57, 'Ghribia', NULL, 100, 25, 'traditionnelle/Ghribia.jpeg', 6),
(58, 'Griwech', NULL, 150, 20, 'traditionnelle/Griwech.jpeg', 6),
(59, 'Kalb El Louz', NULL, 180, 15, 'traditionnelle/Kalb El Louz.jpeg', 6),
(60, 'Makrout', NULL, 130, 30, 'traditionnelle/Makrout .jpeg', 6),
(61, 'M\'khabez', NULL, 180, 15, 'traditionnelle/M\'khabez.jpeg', 6),
(62, 'Msemen', NULL, 130, 20, 'traditionnelle/Msemen.jpeg', 6),
(63, 'Rfiss', NULL, 250, 10, 'traditionnelle/Rfiss.jpeg', 6),
(64, 'Samsa', NULL, 150, 20, 'traditionnelle/Samsa.jpeg', 6),
(65, 'Tcharek', NULL, 150, 20, 'traditionnelle/Tcharek.jpeg', 6),
(66, 'Zlabia', NULL, 100, 30, 'traditionnelle/Zlabia.jpeg', 6);

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `id_utilisateur` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `role` enum('client','admin') DEFAULT 'client',
  `adresse` varchar(255) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id_utilisateur`, `nom`, `prenom`, `email`, `mot_de_passe`, `role`, `adresse`, `telephone`) VALUES
(1, 'abed', 'israa', 'abedisraa@gmail.com', '$2y$10$CyWldsBrsyAD/cv7sN0QkuuLzCG2SyLrw60wc1fnLLDU5Aho6yJym', 'client', 'alger', '0550123345');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`id_categorie`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`id_commande`),
  ADD KEY `id_utilisateur` (`id_utilisateur`);

--
-- Index pour la table `detail_commande`
--
ALTER TABLE `detail_commande`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_commande` (`id_commande`),
  ADD KEY `id_produit` (`id_produit`);

--
-- Index pour la table `produit`
--
ALTER TABLE `produit`
  ADD PRIMARY KEY (`id_produit`),
  ADD KEY `id_categorie` (`id_categorie`);

--
-- Index pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`id_utilisateur`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `categorie`
--
ALTER TABLE `categorie`
  MODIFY `id_categorie` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `commande`
--
ALTER TABLE `commande`
  MODIFY `id_commande` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `detail_commande`
--
ALTER TABLE `detail_commande`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `produit`
--
ALTER TABLE `produit`
  MODIFY `id_produit` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT pour la table `utilisateur`
--
ALTER TABLE `utilisateur`
  MODIFY `id_utilisateur` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`id_utilisateur`) REFERENCES `utilisateur` (`id_utilisateur`);

--
-- Contraintes pour la table `detail_commande`
--
ALTER TABLE `detail_commande`
  ADD CONSTRAINT `detail_commande_ibfk_1` FOREIGN KEY (`id_commande`) REFERENCES `commande` (`id_commande`) ON DELETE CASCADE,
  ADD CONSTRAINT `detail_commande_ibfk_2` FOREIGN KEY (`id_produit`) REFERENCES `produit` (`id_produit`) ON DELETE SET NULL;

--
-- Contraintes pour la table `produit`
--
ALTER TABLE `produit`
  ADD CONSTRAINT `produit_ibfk_1` FOREIGN KEY (`id_categorie`) REFERENCES `categorie` (`id_categorie`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
