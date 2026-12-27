# Ronce

![Ronce](../images/ronce.png)

Une rose jetée par-dessus un mur. Elle ne se déplace jamais, et elle a trouvé une solution : mordre ce qui passe.

| | |
|---|---|
| Points de vie | 44 |
| Armure | 4 |
| Se réveille | quand un joueur approche à 8 blocs |
| Où | 37 dans le labyrinthe et les ronciers |

## Attaques

| Attaque | Dégâts | Quand |
|---|---|---|
| Morsure | 8 | à moins de 3,1 blocs |
| Tournoiement | 6 | à moins de 3,1 blocs, tout autour |
| Fouet | 6, et ralentit | jusqu'à 5,4 blocs |

## Butin

- Baies sucrées (1 à 4)
- Bâtons (0 à 2)
- Teinture rouge (0 à 2)
- Émeraude (25 %)

## Pour la faire apparaître

```
/function rosepine:monstres/invoquer/ronce
```

Modèle : [`blockbench/monstres/ronce.bbmodel`](../blockbench/monstres/ronce.bbmodel), dessiné par `blockbench/recettes/ronce.py`.
