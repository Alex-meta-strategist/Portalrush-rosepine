# Minotaure

![Minotaure](../images/minotaure.png)

Un bœuf de chantier qui a gardé la hache. Il charge tout droit et réfléchit après.

| | |
|---|---|
| Points de vie | 96 |
| Armure | 8 |
| Se réveille | quand un joueur approche à 13 blocs |
| Où | 24 dans le labyrinthe |

## Attaques

| Attaque | Dégâts | Quand |
|---|---|---|
| Coup de hache | 9 | à moins de 3,3 blocs |
| Balayage | 8 | à moins de 3,3 blocs, large |
| Coup de cornes | 7, et te lance en l'air | à moins de 3,3 blocs |
| Charge | 12 | à distance, s'il te voit |

S'il charge dans un mur, il reste sonné 2,6 secondes. C'est le moment de frapper.

## Butin

- Cuir (2 à 5)
- Bœuf cru (1 à 3)
- Lingots d'or (1 à 3)
- Lingots de cuivre (2 à 6)
- Émeraudes (1 à 3, 50 %)

## Pour le faire apparaître

```
/function rosepine:monstres/invoquer/minotaure
```

Modèle : [`blockbench/monstres/minotaure.bbmodel`](../blockbench/monstres/minotaure.bbmodel), dessiné par `blockbench/recettes/minotaure.py`.
