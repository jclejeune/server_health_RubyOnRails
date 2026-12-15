# Server Health

Application Rails qui vérifie si les serveurs web surveillés sont disponibles (`UP`) ou indisponibles (`DOWN`).

Les contrôles s'exécutent automatiquement chaque minute. Le tableau de bord affiche le dernier statut, la latence et l'historique, avec une mise à jour en temps réel.

## Démarrage

Installer les dépendances et préparer les bases de données :

```powershell
bundle install
bundle exec ruby bin/rails db:prepare
```

Dans un premier terminal, démarrer l'application :

```powershell
bundle exec ruby bin/rails server
```

Dans un second terminal, démarrer les tâches d'arrière-plan :

```powershell
bundle exec ruby bin/jobs
```

## Tests

```powershell
bundle exec ruby bin/rails test
```
