# Docker Attack Games — AdminBank

Laboratoire de sécurité auto-contenu, construit avec Docker Compose pour le projet Code213 DevSecOps.

Le joueur se connecte en SSH à un conteneur `attacker` minimal, traverse un réseau segmenté, exploite une injection SQL et capture un flag `CODE213{...}`.

> **Avertissement :** ce lab est vulnérable volontairement. À lancer uniquement en local, jamais sur un serveur public.

## Architecture

```
Ton PC ──SSH──> attacker ──> proxy ──> web-app ──> db (flag)
     127.0.0.1:2222

attack-net   : attacker + proxy
internal-net : proxy + web-app + db   (internal: true)
```

Un seul port est ouvert sur l'hôte : le SSH de `attacker`, sur `127.0.0.1:2222`.

## Démarrage

```bash
docker compose up -d --build
```

## Connexion

```bash
ssh -p 2222 player@127.0.0.1
```

Après une reconstruction, si SSH refuse la connexion (clé changée) :

```bash
ssh-keygen -R "[127.0.0.1]:2222"
```

## Comment réparer la vulnérabilité (Remediation)

La faille est dans `web-app/app.py` : le texte de l'utilisateur est collé dans la requête SQL.

```python

query = f"SELECT ... WHERE nom = '{nom}'"


conn.execute("SELECT ... WHERE nom = %s", (nom,))
```

Avec `%s`, la base traite le texte comme une **valeur**, jamais comme du code SQL.

## Équipe

| Nom | Branche |
| Emir | `feature/emir` |
| Rayen | `feature/rayen` |
| Ferial | `feature/ferial` |
| Salah | `feature/salah` |