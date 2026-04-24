-- ========================================================
-- Script SQL : chiffre d'affaires par produit
-- ========================================================
SELECT 
    product_id,
    -- Identifiant unique du produit dans le système ERP
    -- Utile pour faire des jointures avec d'autres tables

    post_title,
    -- Nom du produit 

    SUM(price * total_sales) AS chiffre_affaires
    -- CALCUL DU CA :
    -- price = prix unitaire du vin (source ERP)
    -- total_sales = nombre d'unités vendues (source Web)
    -- price * total_sales = CA pour ce produit
    -- SUM() additionne au cas où plusieurs lignes existeraient

FROM vins_fusion
-- Table finale après dédoublonnage et fusion des systèmes

GROUP BY product_id, post_title
-- On regroupe par produit
-- pour obtenir une seule ligne de résultat par vin

ORDER BY chiffre_affaires DESC;
-- Du produit le plus rentable au moins rentable
-- Permet d'identifier rapidement les meilleures ventes
