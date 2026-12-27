# Méduse

![Méduse](../images/meduse.png)

Le chef. La meilleure des Tresseuses, enfermée à sa demande.

| | |
|---|---|
| Points de vie | 820 |
| Armure | 10 |
| Se réveille | quand on entre dans l'arène |
| Où | au centre du labyrinthe |

## Attaques

| Attaque | Dégâts | Quand |
|---|---|---|
| Griffes | 11, puis 12 | au contact |
| Queue | 13 | tout autour, à moins de 6,4 blocs. Saute pour l'éviter |
| Flèche | 10, et empoisonne | à distance. Trois à la fois sous la moitié de sa vie |
| Regard | 14, et te change en pierre 2,5 secondes | elle se cache le visage, puis elle regarde |
| Appel |  | sous 540 points de vie : jusqu'à quatre [Ronces](ronce.md) dans l'arène. Elles fanent avec elle |

## Son regard

Trois façons de s'en sortir :

- tourne-lui le dos ;
- mets une colonne entre vous ;
- lève un bouclier : le regard lui revient, elle perd 45 points de vie et reste aveuglée un instant.

## Butin

- Diamants (5 à 9)
- Lingots d'or (8 à 18)
- Fragments de netherite (2 à 4)
- Pommes dorées (3 à 5)
- Émeraudes (8 à 20)

## Pour la faire apparaître

```
/function rosepine:monstres/invoquer/meduse
```

Modèle : [`blockbench/monstres/meduse.bbmodel`](../blockbench/monstres/meduse.bbmodel), dessiné par `blockbench/recettes/meduse.py`.
