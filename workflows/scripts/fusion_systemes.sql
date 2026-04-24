-- ========================================================
-- Script SQL : fusion ERP + Web 
-- ========================================================
-- Ce script crée la table finale 'vins_fusion' qui contient
-- toutes les données nettoyées et dédoublonnées.
--
-- Elle est construite à partir de 'vins_sans_doublons' qui est
-- elle-même issue de 'vins' (fusion ERP + Liaison + Web).
--
-- C'est cette table qui sera utilisée pour tous les calculs
-- de chiffre d'affaires et les exports finaux.

CREATE TABLE vins_fusion AS
-- On sélectionne toutes les colonnes disponibles :
-- - Colonnes ERP    : product_id, onsale_web, price, stock_quantity, stock_status
-- - Colonnes Web    : sku, post_title, total_sales, post_type, etc.
-- - Colonnes calc.  : z_score, categorie (premium/ordinaire)
SELECT *
FROM vins_sans_doublons;
