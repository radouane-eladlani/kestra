# ========================================================
# Script : identifier les vins premium/ordinaires
# ========================================================

import pandas as pd

DATA_DIR = "/kestra/data"

# ------------------------------
# Étape 1 : Charger les fichiers Excel
# ------------------------------
df_erp = pd.read_excel(f"{DATA_DIR}/Fichier_erp.xlsx")
df_web = pd.read_excel(f"{DATA_DIR}/Fichier_web.xlsx")
df_liaison = pd.read_excel(f"{DATA_DIR}/fichier_liaison.xlsx")

print("Fichiers chargés")
print("ERP :", df_erp.shape, " | Web :", df_web.shape, " | Liaison :", df_liaison.shape)

# ------------------------------
# Étape 2 : Fusion ERP + Liaison
# ------------------------------
# On relie le fichier ERP avec le fichier Liaison via product_id
# Cela permet de récupérer l'id_web correspondant à chaque produit ERP
df_erp_web = pd.merge(df_erp, df_liaison, on="product_id", how="left")

print("\nERP fusionné avec Liaison")
print(df_erp_web.head(5))  # Aperçu des 5 premières lignes

# ------------------------------
# Étape 3 : Fusion avec Web
# ------------------------------
# On relie le résultat précédent avec le fichier Web via l'id_web et sku
# Cela permet de récupérer le post_title, total_sales, etc.
df_fusion = pd.merge(df_erp_web, df_web, left_on="id_web", right_on="sku", how="left")

print("\n Fusion avec Web effectuée")
print(df_fusion[['product_id', 'post_title', 'price', 'stock_quantity']].head(5))

# ------------------------------
# Étape 4 : Supprimer les doublons
# ------------------------------
# On supprime les doublons exacts (lignes identiques)
df_fusion = df_fusion.drop_duplicates()

print("\n Doublons supprimés")
print("Nombre de lignes après suppression des doublons :", df_fusion.shape[0])

# ------------------------------
# Étape 5 : Calcul du z-score et catégorisation
# ------------------------------
# On s'assure que la colonne price est en float
df_fusion['price'] = df_fusion['price'].astype(float)

# Calcul du z-score
df_fusion['z_score'] = (df_fusion['price'] - df_fusion['price'].mean()) / df_fusion['price'].std()

# Catégorisation : vin premium si z-score > 2, sinon ordinaire
df_fusion['categorie'] = df_fusion['z_score'].apply(lambda x: 'premium' if x > 2 else 'ordinaire')

print("\n Vins premium et ordinaires identifiés")

# ------------------------------
# Étape 6 : Visualisation
# ------------------------------
print("\n--- Aperçu des vins identifiés ---")
print(df_fusion[['post_title', 'price', 'z_score', 'categorie']].head(10))

# Compter les vins premium et ordinaires
nombre_premium = df_fusion[df_fusion['categorie'] == 'premium'].shape[0]
nombre_ordinaire = df_fusion[df_fusion['categorie'] == 'ordinaire'].shape[0]

print("\n--- Résumé ---")
print(f"Nombre de vins premium : {nombre_premium}")
print(f"Nombre de vins ordinaires : {nombre_ordinaire}")

# ------------------------------
# Étape 7 : Export CSV et Excel
# ------------------------------

# Écrire dans le workspace local (où Kestra détecte les outputFiles)
df_fusion.to_csv(f"{DATA_DIR}/vins_transformes.csv", index=False)
print("\nExport CSV créé :", f"{DATA_DIR}/vins_transformes.csv")

# Export vins premium 
df_fusion[df_fusion['categorie'] == 'premium'].to_csv(f"{DATA_DIR}/vins_premium.csv", index=False)
print("Export CSV vins premium créé :", f"{DATA_DIR}/vins_premium.csv")

# Export vins ordinaires 
df_fusion[df_fusion['categorie'] == 'ordinaire'].to_csv(f"{DATA_DIR}/vins_ordinaires.csv", index=False)
print("Export CSV vins ordinaires créé :", f"{DATA_DIR}/vins_ordinaires.csv")
