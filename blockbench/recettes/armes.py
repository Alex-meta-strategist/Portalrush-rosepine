"""Les six armes de Rosépine : ce que les monstres laissent, et ce que les héros ont perdu.

    PYTHONPATH=<skill>/scripts python armes.py ../armes
"""
import sys
from pathlib import Path

import dessiner_armes as D
from dessiner_armes import Arme, motif

SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "armes")
SORTIE.mkdir(parents=True, exist_ok=True)
D.MATIERES.update({k: D.T(*v) for k, v in {
    "ronce": ((42, 26, 24), (58, 36, 30), (76, 48, 38), (94, 62, 46)), "epine": ((112, 46, 38), (146, 64, 50), (180, 90, 68), (212, 128, 98)), "petale": ((150, 34, 52), (184, 48, 68), (212, 70, 92), (232, 104, 124)),
    "petale_clair": ((212, 108, 138), (232, 142, 166), (244, 176, 194), (252, 208, 220)), "feuille": ((62, 82, 24), (88, 110, 32), (114, 138, 42), (142, 166, 56), (170, 192, 78)), "bois_pale": ((126, 112, 84), (152, 138, 104), (176, 162, 126), (198, 186, 150)),
    "rose": ((214, 62, 122), (242, 112, 160), (255, 170, 200), (255, 226, 238)), "bronze": ((92, 58, 28), (128, 84, 40), (164, 112, 56), (200, 148, 80), (230, 186, 116)), "verdigris": ((38, 92, 80), (54, 120, 102), (76, 148, 124), (106, 176, 148)),
    "ivoire": ((150, 134, 104), (184, 168, 134), (212, 198, 166), (232, 222, 196)), "ecaille": ((24, 62, 48), (34, 84, 62), (48, 108, 78), (68, 134, 96), (98, 162, 118)), "ventre": ((150, 164, 104), (174, 188, 124), (198, 208, 148), (218, 226, 176)),
    "peau_gorgone": ((112, 146, 112), (134, 168, 130), (156, 188, 148), (178, 206, 168)), "nuit": ((12, 10, 14), (22, 18, 24), (34, 28, 36), (44, 38, 46))}.items()})
brille = dict(lumiere=15)

# ---- Fouet de Ronce : une liane d'épines qui se courbe
A = Arme("fouet_ronce", graine=3)
A.groupe("poignee")
A.centre("pommeau", 8, -8, -5.4, 3, 3, "petale")
A.centre("pommeau_coeur", 8, -8.6, -7.6, 1.8, 1.8, "petale_clair")
A.centre("poignee", 8, -5.4, 4, 2.2, 2.2, "cuir")
A.centre("collet", 8, 3.6, 5.6, 3.4, 3.4, "feuille")
A.groupe("liane")
p = (8, 5)
for i, (a, l, w) in enumerate(((12, 5, 2.2), (0, 5, 2), (-22.5, 5, 1.8), (-45, 5, 1.6), (-67.5, 4, 1.4), (-90, 3.4, 1.2), (-112.5, 3, 1))):
    q = A.segment(f"liane_{i}", p, a, l, w, w - .1 * i % .3, "ronce", recul=.4)
    m = ((p[0] + q[0]) / 2, (p[1] + q[1]) / 2)
    A.segment(f"epine_{i}_a", m, a + 67.5, 2.6, .9, .8, "epine")
    A.segment(f"epine_{i}_b", q, a - 67.5, 2.4, .8, .7, "epine")
    p = q
A.segment("dard", p, -135, 2.6, 1, .9, "epine")
A.enregistrer(SORTIE / "fouet_ronce.bbmodel", poignee=-.5, echelle=.56, angle=-12)

# ---- Sceptre de Sève : une branche de dryade, une fleur ouverte au bout
A = Arme("sceptre_seve", graine=5)
A.groupe("branche")
A.centre("bout", 8, -14, -11.4, 1.6, 1.6, "bois_noir")
A.centre("branche_bas", 8, -11.6, 0, 2, 2, "bois_pale")
A.centre("prise", 8, -3, 3.4, 2.5, 2.5, "feuille")
A.centre("branche_haut", 8, 3, 14, 1.9, 1.9, "bois_pale")
A.segment("rameau_a", (8, 9), 45, 5, 1.2, 1.2, "bois_noir")
A.segment("rameau_b", (8, 12), -45, 4.4, 1.2, 1.2, "bois_noir")
A.cube("feuille_a", (2.6, 11, 6.6), (5.4, 14, 9.4), "feuille", tourne=("z", 22.5))
A.cube("feuille_b", (10, 13.8, 6.8), (12.4, 16.4, 9.2), "feuille", tourne=("z", -22.5))
A.groupe("fleur")
A.centre("sepales", 8, 13.6, 15.4, 4.4, 4.4, "feuille")
A.centre("coeur", 8, 15, 20, 2.6, 2.6, "rose", **brille)
for i, (x, z, a, ax) in enumerate(((4.4, 8, 22.5, "z"), (11.6, 8, -22.5, "z"), (8, 4.4, -22.5, "x"), (8, 11.6, 22.5, "x"))):
    A.cube(f"petale_{i}", (x - (2.2 if ax == "x" else .5), 15, z - (2.2 if ax == "z" else .5)), (x + (2.2 if ax == "x" else .5), 21, z + (2.2 if ax == "z" else .5)), "petale", tourne=(ax, a), pivot=(x, 15, z))
    A.cube(f"petale_bout_{i}", (x - (1.5 if ax == "x" else .4), 20.6, z - (1.5 if ax == "z" else .4)), (x + (1.5 if ax == "x" else .4), 22.4, z + (1.5 if ax == "z" else .4)), "petale_clair", tourne=(ax, a), pivot=(x, 15, z))
A.enregistrer(SORTIE / "sceptre_seve.bbmodel", poignee=0, echelle=.54, angle=-12)

# ---- Labrys : la hache à deux lames du Minotaure
A = Arme("labrys", graine=7)
A.groupe("manche")
A.centre("pommeau", 8, -14, -11, 3.6, 3.6, "bronze")
A.centre("manche", 8, -11, 25, 2.2, 2.2, "bois_noir")
A.centre("prise_bas", 8, -7, -1, 2.7, 2.7, "cuir")
A.centre("prise_haut", 8, 3, 8, 2.7, 2.7, "cuir")
A.centre("pointe", 8, 25, 29, 1.4, 1.4, "fil")
A.groupe("lames")
A.centre("moyeu", 8, 15.6, 23.4, 4.6, 4.2, "bronze", motif=[motif([".33.", "3..3", "3..3", "3..3", ".33."], "verdigris")])
A.centre("oeil", 8, 18.6, 20.4, 1.8, 4.8, "rose", **brille)
for s, n in ((-1, "a"), (1, "b")):
    X = lambda u0, u1: (min(8 + s * u0, 8 + s * u1), max(8 + s * u0, 8 + s * u1))
    for nom, (u0, u1), (y0, y1), e, m in (("racine", (2, 5.4), (16.6, 22.4), 1.5, "acier"), ("lame", (5, 9.6), (14.6, 24.4), 1.3, "acier"), ("tranchant", (9.2, 11.2), (13, 26), .9, "fil")):
        x = X(u0, u1)
        A.cube(f"{nom}_{n}", (x[0], y0, 8 - e / 2), (x[1], y1, 8 + e / 2), m, sens="y")
    x = X(7.6, 9.8)
    A.cube(f"croc_haut_{n}", (x[0], 24.2, 7.5), (x[1], 26.8, 8.5), "fil", sens="y")
    A.cube(f"croc_bas_{n}", (x[0], 12.2, 7.5), (x[1], 14.8, 8.5), "fil", sens="y")
A.enregistrer(SORTIE / "labrys.bbmodel", poignee=0, echelle=.46, angle=-12)

# ---- Harpè : la faucille de celui qui a failli réussir
A = Arme("harpe", graine=9)
A.groupe("poignee")
A.centre("pommeau", 8, -8, -5.4, 3, 3, "or")
A.centre("poignee", 8, -5.4, 3.4, 2, 2, "cuir")
A.cube("garde", (3.6, 3.2, 6.2), (12.4, 5.2, 9.8), "or", sens="x")
A.cube("garde_pierre", (7, 3.4, 5.9), (9, 5, 10.1), "rose", **brille)
A.groupe("lame")
A.centre("lame_bas", 8, 5, 18, 3, 1.3, "fil")
A.cube("dos", (9.1, 5, 7.1), (10, 18, 8.9), "or", sens="y")
A.centre("lame_haut", 8, 17.6, 25, 2.6, 1.1, "fil")
A.centre("lame_pointe", 8, 24.6, 29, 1.6, .9, "fil")
p = (7.2, 14)
for i, (a, l, w) in enumerate(((67.5, 4.4, 2.6), (45, 4.2, 2.3), (22.5, 3.8, 2), (0, 3.2, 1.5))):
    p = A.segment(f"croc_{i}", p, a, l, w, 1 - i * .08, "fil", recul=.5)
A.enregistrer(SORTIE / "harpe.bbmodel", poignee=-1, echelle=.56, angle=-14)

# ---- Arc de Méduse : ivoire et or, une corde qui luit
A = Arme("arc_meduse", graine=11)
A.groupe("arc")
A.centre("poignee", 8, 4.5, 11.5, 2.4, 2.4, "cuir")
A.centre("bague_haut", 8, 11, 12.2, 3, 3, "or")
A.centre("bague_bas", 8, 3.8, 5, 3, 3, "or")
for s, n in ((1, "haut"), (-1, "bas")):
    p = (8, 8 + s * 4)
    for i, (a, l, w) in enumerate(((-14, 7, 2.1), (-34, 6, 1.8), (-52, 5, 1.5))):
        p = A.segment(f"branche_{n}_{i}", p, a if s > 0 else 180 - a, l, w, w, "ivoire", recul=.3)
    p = A.segment(f"tete_{n}", p, -22.5 if s > 0 else 202.5, 3.2, 2.2, 2.2, "ecaille")
    A.segment(f"langue_{n}", p, 0 if s > 0 else 180, 1.6, .5, .5, "petale")
    bout = p
A.cube("corde", (17.2, -8.6, 7.8), (17.6, 24.6, 8.2), "rose", **brille)
A.enregistrer(SORTIE / "arc_meduse.bbmodel", poignee=8, echelle=.62, angle=-6)

# ---- Tête de Méduse : tenue par les cheveux, le regard vers l'avant
A = Arme("tete_meduse", graine=13)
A.groupe("cheveux")
A.centre("prise", 8, 13.5, 19, 4, 4, "ecaille")
A.centre("lien", 8, 13, 14.4, 5, 5, "or")
for i, (x, z, a, l) in enumerate(((4.6, 6, 45, 6), (11.4, 6, -45, 6), (5.4, 10, 67.5, 5), (10.6, 10, -67.5, 5), (8, 11.4, 22.5, 4))):
    q = A.segment(f"serpent_{i}", (x, 12), a, l, 1.8, 1.8, "ecaille", z=z)
    b = A.segment(f"serpent_tete_{i}", q, a + (90 if a > 0 else -90), 3, 2.3, 2.1, "ecaille", z=z, recul=.6)
    A.segment(f"serpent_langue_{i}", b, a + (90 if a > 0 else -90), 1.2, .4, .4, "petale", z=z)
A.groupe("tete")
A.cube("crane", (3.4, 4, 3.6), (12.6, 13, 12.4), "peau_gorgone", motif=[motif([".........", ".........", "000...000", ".000.000.", ".........", ".........", "..11111..", "........."], "nuit", ("north", "south"))])
A.cube("coiffe", (3, 10.8, 3.2), (13, 13.4, 12.8), "ecaille", sens="x")
A.cube("diademe", (2.9, 10, 3.1), (13.1, 11.2, 12.9), "or", sens="x")
for f, z0, z1 in (("a", 3.2, 3.9), ("b", 12.1, 12.8)):
    A.cube(f"oeil_g_{f}", (4.2, 7.8, z0), (6.8, 9.2, z1), "rose", **brille)
    A.cube(f"oeil_d_{f}", (9.2, 7.8, z0), (11.8, 9.2, z1), "rose", **brille)
A.cube("cou", (6, 2, 6), (10, 4.2, 10), "ecaille")
A.enregistrer(SORTIE / "tete_meduse.bbmodel", poignee=17, echelle=.58, angle=0)
