# Shadow Blade

Version web de Shadow Blade, avec authentification Supabase et sauvegarde cloud.

## Fichiers
- `index.html` : jeu complet.
- `shadow_blade_cloud_saves.sql` : schéma SQL de sauvegarde (déjà appliqué au projet Supabase associé).

## Publication GitHub Pages
Dans GitHub : Settings → Pages → Build and deployment → Deploy from a branch → `main` → `/(root)` → Save.
Le site sera publié à l'adresse https://trakenard34-ui.github.io/supabase/ (après activation et déploiement).

## Configuration Supabase
Projet : `bmuyudetgxswhfixgpwl`.
La clé publique publishable est utilisée dans le client. Ne jamais ajouter une clé `service_role` au HTML.
Dans Supabase → Authentication → URL Configuration, ajouter l'URL du site publiée aux Site URL / Redirect URLs après activation de GitHub Pages.
