# Agents : ce que tu peux changer dans Mac Control

Cette page s'adresse à un agent (Claude, Codex, Gemini…) à qui on demande quelque chose sur Mac Control ou un plugin.

## Ce que tu peux faire

- **Créer un plugin**, dans son propre dossier `<nom>.mcplugin`, avec son propre `id`. Le contrat dit comment :
  [version 1.15](1.15.md).
- **L'essayer** dans `~/Library/Application Support/mac-control/Plugins (dev)/`. La personne l'accepte une fois, puis Mac
  Control le relance à chaque fichier que tu changes.
- **Changer un plugin que la personne a créé**, là où elle garde ses sources.

## Ce que tu ne fais pas

- **Changer Mac Control** (`/Applications/Mac Control.app`). L'app est signée et validée par Apple : modifiée, elle peut
  ne plus s'ouvrir.
- **Changer un plugin installé**, dans `~/Library/Application Support/mac-control/Plugins/`. Mac Control contrôle chaque
  fichier : il arrête le plugin, prévient la personne et lui propose de remettre la version d'origine.
- **Écrire dans `acceptations.json`, `github-plugins.json` ou `Originaux/`**. C'est la personne qui accepte un plugin,
  dans Mac Control.

## Un plugin installé ne marche pas

Ne le répare pas sur place. Lis son journal (la page du plugin, « Journal »), puis dis à la personne ce que tu as trouvé :
elle peut le mettre à jour, ou prévenir son auteur. S'il lui faut autre chose, propose-lui un nouveau plugin.
