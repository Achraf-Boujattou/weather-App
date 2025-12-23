# 🔧 Configuration de la Clé API Pexels

## Pourquoi une clé API Pexels ?

L'application utilise l'API Pexels pour afficher des images dynamiques des villes recherchées. Cette API gratuite offre :
- ✅ 200 requêtes par heure
- ✅ Accès à des millions d'images haute qualité
- ✅ Pas d'attribution requise
- ✅ Utilisation commerciale autorisée

## Étapes de Configuration

### 1. Créer un Compte Pexels

1. Allez sur [https://www.pexels.com/api/](https://www.pexels.com/api/)
2. Cliquez sur **"Get Started"** ou **"Sign Up"**
3. Créez votre compte gratuitement (email + mot de passe)

### 2. Générer une Clé API

1. Une fois connecté, allez dans votre **Dashboard**
2. Naviguez vers **"Your API Key"**
3. Copiez votre clé API (format : longue chaîne alphanumérique)

### 3. Configurer dans le Projet

1. Ouvrez le fichier `lib/services/api_keys.dart`
2. Localisez la ligne :
   ```dart
   static const String pexelsApiKey = 'VOTRE_CLE_PEXELS_ICI';
   ```
3. Remplacez `'VOTRE_CLE_PEXELS_ICI'` par votre clé :
   ```dart
   static const String pexelsApiKey = 'votre_cle_secrete_ici';
   ```
4. Sauvegardez le fichier

### 4. Vérification

1. Lancez l'application :
   ```bash
   flutter run
   ```
2. Recherchez une ville (ex: "Paris")
3. Allez dans **Détails** puis cliquez sur **"Découvrir Paris"**
4. Vous devriez voir un carrousel avec des images de Paris

## ⚠️ Notes Importantes

- **Ne partagez jamais votre clé API** publiquement (Git, forums, etc.)
- La clé est gratuite et limitée à 200 requêtes/heure
- L'app fonctionne sans clé Pexels mais sans images de ville
- Pour production, utilisez des variables d'environnement

## 🆘 Dépannage

### "Clé API non configurée"
➡️ Vérifiez que vous avez bien remplacé `'VOTRE_CLE_PEXELS_ICI'`

### "Clé API invalide"
➡️ Vérifiez que vous avez copié la clé complète sans espaces

### "Limite de requêtes atteinte"
➡️ Attendez une heure, la limite se réinitialise

### Pas d'images affichées
➡️ Vérifiez votre connexion internet
➡️ Vérifiez que la clé est correctement configurée

## 📚 Ressources

- [Documentation Pexels API](https://www.pexels.com/api/documentation/)
- [Limites et Tarifs](https://www.pexels.com/api/#pricing)
- [Termes d'Utilisation](https://www.pexels.com/api/license/)
