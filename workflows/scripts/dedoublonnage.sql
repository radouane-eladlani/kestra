-- ========================================================
-- Script SQL : identifier les doublons dans la table vins
-- ========================================================
-- Ce script permet de détecter les produits qui apparaissent
-- plusieurs fois dans la table vins (après fusion ERP + Web).
-- Il ne supprime rien, il affiche uniquement les doublons
-- pour permettre de les identifier avant nettoyage.
-- ========================================================

SELECT 
    product_id,                -- Identifiant unique du produit ERP
    COUNT(*) AS nb_occurences  -- Nombre de fois que ce produit apparaît

FROM vins
-- 'vins' est la table brute issue de la fusion ERP + Liaison + Web
-- Elle peut contenir des doublons si un produit a plusieurs lignes

GROUP BY product_id
-- On regroupe toutes les lignes qui ont le même product_id
-- pour pouvoir les compter ensemble

HAVING COUNT(*) > 1
-- On ne garde que les produits qui apparaissent plus d'une fois (doublons)

ORDER BY nb_occurences DESC;
-- On affiche en premier les produits les plus dupliqués
-- utile pour identifier les cas les plus problématiques
