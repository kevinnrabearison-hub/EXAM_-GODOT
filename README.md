# EXAM GODOT - Jeu de Plateforme Procédural

##  Description du Jeu

EXAM GODOT est un jeu arcade infini où le joueur contrôle une étoile qui doit esquiver des obstacles dans un monde généré de manière procédurale. Le jeu présente une génération de niveaux dynamique qui crée des expériences de jeu uniques à chaque partie.

##  Objectif

- Survivre le plus longtemps possible
- Éviter les obstacles (lignes et plateformes)
- Obtenir le score le plus élevé
- Battre votre record personnel

##  Contrôles

- **Z / Flèche Haut** : Déplacer vers le haut
- **S / Flèche Bas** : Déplacer vers le bas  
- **R** : Redémarrer (après game over)

---

##  Architecture du Code

### Structure des Fichiers Principaux

```
Scene/
├── intro.tscn          # Scène d'introduction avec menu
├── intro.gd            # Script du menu principal
├── main.tscn           # Scène principale du jeu
├── Global.gd           # Contrôleur principal du jeu
├── player.tscn         # Scène du joueur
├── player.gd           # Script du joueur
├── TileMapLine.gd      # Génération procédurale des niveaux
├── Label.gd            # Gestion du score
└── Camera2D.gd         # Contrôle de la caméra
```

---

##  Algorithme de Génération Procédurale

### Approche Basée sur Grille (TileMap)

Le jeu utilise une approche par grille pour générer les niveaux :

1. **Division en grille** : Le monde est divisé en cellules de 80x16 pixels
2. **Placement aléatoire** : Les tuiles (lignes/obstacles) sont placées sur la grille
3. **Progression infinie** : Nouvelles tuiles générées continuellement

### Algorithme de Génération

```gdscript
# Dans TileMapLine.gd - Logique principale

func _ready():
    # Calcul de l'index Y basé sur la hauteur de l'écran
    y_index = int(get_viewport().get_visible_rect().size.y / tile_size.y) - 2
    
func _process(delta):
    # Génération continue des tuiles
    if x_position < camera_position.x + screen_width:
        generate_tile()
        x_position += tile_size.x
    
func generate_tile():
    # Placement aléatoire : lignes puis obstacles
    if randi() % 2 == 0:
        place_line()
    else:
        place_obstacle()
```

### Étapes de l'Algorithme

1. **Calcul Y-index** : Assure que les tuiles restent dans les limites de l'écran
2. **Placement des tuiles** : Alternance entre lignes et obstacles pour la diversité
3. **Progression infinie** : Mouvement continu de la coordonnée X pour créer l'illusion d'un monde infini

---

## 💾 Système de Score et Sauvegarde

### Gestion du Score

```gdscript
# Dans Label.gd
func _on_score():
    score += 1
    text = str(score)
    # Mise à jour du score actuel dans le Global
    get_parent().get_parent().current_score = score
```

### Sauvegarde du Meilleur Score

```gdscript
# Dans Global.gd
func save_best_score():
    if current_score > best_score:
        best_score = current_score
        var save_file = FileAccess.open("user://best_score.save", FileAccess.WRITE)
        save_file.store_32(best_score)
        save_file.close()
        return true  # Nouveau record
    return false
```

- **Persistance** : Le meilleur score est sauvegardé dans `user://best_score.save`
- **Chargement automatique** : Au démarrage du jeu
- **Détection de record** : Animation spéciale si nouveau record

---

##  Composants Visuels et Audio

### Assets Utilisés

- **Joueur** : `Assets/star.png` - Étoile jaune
- **Obstacles** : `Assets/Line.png` et `Assets/Plate.png`
- **Arrière-plan** : `Assets/Background.png`
- **Police** : `Assets/Fonts/LexendGiga-Bold.ttf`
- **Sons** : `Assets/Sounds/score.wav` et `game_over.wav`

### Interface Utilisateur

1. **Menu Principal** : "EXAM GODOT" avec boutons PLAY/EXIT
2. **Interface de Jeu** : 
   - Score actuel (grand, centre)
   - Meilleur score (or, en haut)
3. **Game Over** : Son de fin + rechargement automatique

---

##  Détails Techniques

### Physique et Collisions

- **Calque 1** : Player
- **Calque 2** : Obstacles  
- **Calque 3** : Pickups (réservé pour future utilisation)

### Performance

- **Gestion dynamique** : Seules les tuiles visibles sont gardées en mémoire
- **Suppression automatique** : Tuiles hors écran supprimées
- **Optimisation TileMap** : Utilisation efficace des ressources

### Configuration du Projet

```ini
# project.godot - Configuration principale
config/name="EXAM GODOT"
run/main_scene="res://Scene/intro.tscn"
window/size/viewport_width=800
window/size/viewport_height=600
```

---

##  Flux du Jeu

1. **Lancement** : Écran d'intro "EXAM GODOT"
2. **Menu** : Bouton PLAY pour commencer
3. **Jeu** : Génération procédurale infinie
4. **Collision** : Game Over + son
5. **Score** : Sauvegarde si nouveau record
6. **Recommencer** : Retour automatique au menu

---
##  Fonctionnalités Implémentées

###  Core Gameplay
- Mouvement fluide du joueur (haut/bas)
- Génération procédurale infinie des niveaux
- Système de collision précis
- Score en temps réel

###  Système de Progression
- Sauvegarde persistante du meilleur score
- Détection automatique des nouveaux records
- Affichage du meilleur score en temps réel

###  Interface Utilisateur
- Menu principal professionnel
- Interface de jeu claire
- Feedback visuel et audio

###  Performance
- Gestion optimisée de la mémoire
- Suppression des tuiles hors écran
- Fluidité du gameplay

---

##  Comment Jouer

1. Lancez le projet dans Godot
2. Cliquez sur "PLAY" dans le menu
3. Utilisez Z/S ou les flèches pour éviter les obstacles
4. Survivez le plus longtemps possible
5. Essayez de battre votre record !

---

##  Possibilités d'Amélioration

- Ajouter des power-ups
- Différents types d'obstacles
- Niveaux de difficulté progressifs
- Musique de fond dynamique
- Effets visuels améliorés
- Mode multijoueur

---

*Projet développé avec Godot 4.6 pour examen de programmation de jeux vidéo.*