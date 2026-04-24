-- ========================================================
-- Script SQL : garder une seule ligne par produit
-- ========================================================
-- Ce script supprime les doublons en ne conservant qu'une
-- seule ligne par product_id 

CREATE TABLE vins_sans_doublons AS
SELECT *
FROM (
    SELECT *,
        -- ROW_NUMBER() attribue un numéro à chaque ligne
        -- PARTITION BY product_id : on repart de 1 pour chaque produit
        -- ORDER BY product_id : ordre stable et déterministe
        ROW_NUMBER() OVER(
            PARTITION BY product_id
            ORDER BY product_id
        ) AS rn
    FROM vins
) t
-- On garde uniquement la première ligne de chaque groupe (rn = 1)
-- toutes les lignes suivantes (doublons) sont exclues
WHERE rn = 1;
