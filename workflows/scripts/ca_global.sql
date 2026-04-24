-- ========================================================
-- Script SQL : chiffre d'affaires global
-- ========================================================
-- Ce script calcule le chiffre d'affaires total de l'entreprise
-- en additionnant le CA de tous les produits.

SELECT 
    SUM(price * total_sales) AS chiffre_affaires_global
    -- On multiplie le prix par les ventes pour chaque produit
    -- puis SUM() additionne tous ces résultats en un seul total
FROM vins_fusion;
