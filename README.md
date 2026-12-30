# Rosépine, où il ne faut regarder personne trop longtemps

![Le labyrinthe](images/labyrinthe.jpg)

Une île de [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Une forêt de cyprès de 384 blocs sur 384, et au milieu un labyrinthe rond de 225 blocs. Dehors les haies, puis la pierre, puis le marbre. Au centre, Méduse, qui a demandé elle-même qu'on l'enferme.

À lire : [l'histoire de l'île](histoire/histoire.md) et [la fiche de son peuple](histoire/peuple.md).

## Installer

1. Copie le contenu de `monde/` dans un nouveau dossier de `saves/`.
2. Dans son dossier `datapacks/`, copie les sept datapacks de `datapacks/`, puis les quatre du socle ([Portalrush](https://github.com/Alex-meta-strategist/Portalrush)).
3. Copie `resourcepacks/rosepine-textures` dans ton dossier `resourcepacks`, puis active-le dans Options > Packs de ressources.
4. Ouvre le monde. Les coffres se remplissent en quelques secondes.

Essayé avec Minecraft Horizon (versions du 25 et du 27 décembre 2026), en solo, et le socle Portalrush du 27 décembre 2026 (`27a06ff`). Pas encore essayé en multijoueur ni avec des shaders.

## Commandes

| Commande | Effet |
|---|---|
| `/function portalrush:menu` | Affiche le menu |
| `/function rosepine:depart` | Va au point de départ |
| `/function rosepine:reinitialiser` | Remet l'île à neuf : monstres et coffres |
| `/function rosepine:armes/recevoir` | Donne les six armes |
| `/function rosepine:monstres/oeufs/recevoir` | Donne les œufs |
| `/function rosepine:histoire/recevoir` | Donne les cinq livres |

## Les monstres

![Les monstres](images/monstres.png)

| Monstre | Points de vie | Nombre | Rôle |
|---|---|---|---|
| [Dryade](fiches/dryade.md) | 65 | 29 | Épines et racines à distance, se soigne |
| [Ronce](fiches/ronce.md) | 72 | 37 | Ne bouge pas, mord et fouette |
| [Minotaure](fiches/minotaure.md) | 90 | 24 | Charge en ligne droite, s'assomme contre les murs |
| [Méduse](fiches/meduse.md) | 820 | 1 | Le chef |

![L'arène](images/arene.jpg)

## Les armes

| Arme | Dégâts | Pouvoir | Où |
|---|---|---|---|
| Fouet de Ronce | 4,5 | Frappe de loin et ralentit la cible | Coffres des ronciers et des haies |
| Sceptre de Sève | 3 | Clic droit : te soigne, toi et tes amis | Coffres des arbres mères |
| Labrys du Minotaure | 8 | Un coup sur trois fauche tout autour | Coffres de la pierre et des cours |
| Harpè | 5 | Tranche deux fois plus fort une cible ralentie | La cour du Visage |
| Arc de Méduse | 3, plus les flèches | Chaque flèche fige un instant la cible | L'arène |
| Tête de Méduse | 3 | Clic droit : pétrifie ce qui te fait face, toutes les 20 s | L'arène |

## Trouver le centre

![Le plan](images/plan.png)

Les gens de pierre fuient Méduse. Marche dans l'autre sens. Les lieux et leur position sont dans [la fiche du peuple](histoire/peuple.md#les-lieux).

## Changer quelque chose

| Pour changer | Va dans | Puis lance |
|---|---|---|
| La place d'un monstre ou d'un coffre, le départ, le chef | `ile.json` | `generer_ile.py` du socle |
| La vie, les dégâts, les attaques d'un monstre | `monstres.json` | `fabriquer_monstres.py` |
| Les chiffres d'une arme | `armes.json` | `fabriquer_armes.py` |
| Un modèle | `blockbench/` | `fabriquer_monstres.py` ou `fabriquer_armes.py` |
| Un pouvoir | les dossiers `pouvoir/` des datapacks | rien |
| Un coffre ou un livre | `loot_table/coffres/` et `loot_table/livres/` | rien |
| Le relief ou le labyrinthe | `terrain/fabriquer_ile.py` et `terrain/dedale.py`, après avoir déplacé `monde/` | `fabriquer_ile.py`, puis `placer.py` |

## Équilibrage

Les points de vie et les dégâts de ce README sont ceux du jeu. Ils sont réglés après la fabrication des datapacks, par `serveur/equilibre/equilibre.py` du dépôt [Portalrush](https://github.com/Alex-meta-strategist/Portalrush) (la marque est dans `equilibre.json`). Les fiches `monstres.json` et `armes.json`, et les pages de `fiches/`, gardent les chiffres d'avant : si tu refabriques l'île, relance ensuite `bonus_armures.py`, puis `equilibre.py`.
