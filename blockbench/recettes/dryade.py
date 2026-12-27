"""Dryade : l'esprit d'un cyprès. Corps d'écorce pâle, cheveux de feuilles, des fleurs là où une autre porterait des bijoux."""
from math import cos, pi, sin as s_

from commun import SORTIE, arret, cache, dessin, doux, elan, fleur, monstre, sin

M = monstre("dryade", 21)
M.bipede(hanches=15, epaules=27, ecart_epaules=5.5, ecart_jambes=2.2, coude=20, main=13, tete=29, taille=17)

# le tronc : une taille fine, un nœud du bois à la place du cœur
M.cube("body", "bassin", (-3.5, 13.5, -2.5), (7, 4, 5), "bois_pale")
M.cube("body", "ceinture", (-4, 14.6, -3), (8, 3, 6), "feuille", gonfle=.35, franges=2)
M.cube("torso", "taille", (-2.5, 17, -2), (5, 5, 4), "bois_pale", gonfle=.1)
M.cube("torso", "buste", (-4, 21, -2.5), (8, 6, 5), "bois_pale", dessus=("feuille", 2), motifs=dessin([".s....s.", "s.s..s.s", "...rr...", "...rr..."], {"s": ("bois_sombre", 1), "r": ("rose", 2)}, v=1))
M.paire("torso", "epaulette", (3.6, 25, -3), (5, 3, 6), "feuille", tourne=(0, 0, -16), franges=1)
fleur(M, "torso", "fleur_epaule", (6.4, 27.4, -.5), 4, tourne=(0, 20, -16))
M.cube("torso", "cou", (-1.5, 26, -1.5), (3, 4, 3), "bois_pale")

# la tête : un masque de bois clair, deux yeux roses, une couronne de fleurs
M.cube("head", "crane", (-4, 29, -4), (8, 8, 8), "bois_pale", motifs=[dessin(["nnn..nnn", ".nn..nn.", "........", "........", "..s..s..", "...ss..."], {"n": ("nuit", 1), "s": ("bois_sombre", 0)}, v=2), dessin(["s", "s", ".", "s"], {"s": ("bois_sombre", 1)}, u=6, v=0)])
M.os("fx_yeux", (0, 34, -4), "head")
M.paire("fx_yeux", "oeil", (1.2, 33.2, -4.35), (2, 1, 1), "rose")
M.cube("head", "nez", (-.5, 31.5, -4.8), (1, 2, 1), "bois_pale")
M.cube("head", "frange", (-4, 34.4, -4.4), (8, 3, 9), "feuille", gonfle=.45, franges=1)
M.cube("head", "touffe", (-3, 36.6, -3), (6, 2, 7), "feuille", gonfle=.3)
M.paire("head", "meche", (3.3, 24, -3.4), (2, 11, 3), "feuille", franges=5, tourne=(0, 0, 4))
M.os("cheveux", (0, 35, 4.4), "head")
M.cube("cheveux", "cheveux", (-4, 22, 3.6), (8, 14, 2), "feuille", gonfle=.2, franges=2)
M.os("cheveux_bas", (0, 23, 4.8), "cheveux")
M.cube("cheveux_bas", "cheveux_bas", (-3.5, 12, 4), (7, 12, 1), "feuille_sombre", gonfle=.2, franges=6)
M.souple("cheveux", (0, 23, 4.8), raideur=70, amorti=8, bornes=(-4, 60))
M.souple("cheveux_bas", (0, 12, 4.8), raideur=45, amorti=6, bornes=(-8, 60))
for i, (x, z, t) in enumerate(((-3.6, -3.8, 3), (-1, -4.6, 2), (2.2, -4.4, 3), (4.4, -1.6, 3), (-4.6, 0, 2))):
    fleur(M, "head", f"couronne_{i}", (x, 37, z), t, tourne=(18 if z < -3 else 0, 30 * i, -14 if x > 3 else 14 if x < -3 else 0))
M.paire("head", "rameau", (2.4, 36, 0), (1, 8, 1), "bois_sombre", tourne=(12, 0, -26), pivot=(2.9, 37, .5))
M.paire("head", "rameau_court", (5, 40, 1.4), (1, 4, 1), "bois_sombre", tourne=(-10, 0, 22), pivot=(5.5, 41, 2))
M.paire("head", "bouquet", (4.8, 42.6, .4), (3, 3, 3), "feuille", tourne=(10, 20, -20))
M.paire("head", "oreille", (3.8, 31.5, -1), (4, 2, 1), "bois_pale", tourne=(0, 24, 22), pivot=(4, 32.5, -.5))

# bras fins qui s'épaississent en branche, trois doigts longs
M.membre("arm", 3, 3, "bois_pale", haut=1)
M.membre("forearm", 3, 3, "bois_sombre", haut=.4, gonfle=.25)
M.paire("forearm", "lierre", (3.8, 16, -2), (4, 2, 4), "feuille", franges=1)
M.membre("main", 3, 3, "bois_pale", haut=.6, longueur=2, nom="paume")
for i, (x, z, r) in enumerate(((4.2, -1.4, 10), (5.2, -1.6, 4), (6.2, -1.2, -6))):
    M.paire("main", f"doigt_{i}", (x, 7.4, z), (1, 5, 1), "bois_sombre", tourne=(r, 0, 0), pivot=(x + .5, 12, z + .5))

# jambes : deux racines tressées, un pied qui s'agrippe
M.membre("leg", 4, 4, "bois_pale", haut=1)
M.membre("shin", 3, 3, "bois_sombre", haut=.5, bas=.5, gonfle=.15)
M.membre("shin", 3, 3, "feuille", haut=-2, longueur=4, nom="cheville", gonfle=.55, franges=1)
M.pied("foot", 4, 6, "bois_sombre", hauteur=2, talon=2)
for nom, z, s, m in (("pan_avant", -3.6, -1, "feuille"), ("pan_arriere", 2.6, 1, "feuille_sombre")):
    M.os(nom, (0, 16, z + .5), "body")
    M.cube(nom, nom, (-3.5, 5, z), (7, 11, 1), m, gonfle=.1, franges=6)
    M.pan(nom, s)
M.paire("body", "pan_cote", (3.1, 6, -2.5), (1, 10, 5), "feuille", tourne=(0, 0, 7), pivot=(3.6, 16, 0), franges=5)

# l'épine qu'elle lance, et les racines qui attrapent : cachées
cache(M, "fx_epine", (5.5, 8, -3), "main_right")
M.cube("fx_epine", "epine_coeur", (4, 6.5, -9), (3, 3, 9), "rose", tourne=(0, 0, 45))
M.cube("fx_epine", "epine_pointe", (4.5, 7, -13), (2, 2, 5), "epine", tourne=(0, 0, 45))
for i, r in enumerate((0, 90, 180, 270)):
    M.cube("fx_epine", f"epine_feuille_{i}", (5, 9, -3), (1, 3, 4), "feuille", tourne=(0, 0, r), pivot=(5.5, 8, -1))
cache(M, "racines_sol", (0, 0, 0), "root")
for i in range(7):
    a = 2 * pi * i / 7
    x, z = 9 * cos(a), 9 * s_(a)
    M.cube("racines_sol", f"griffe_{i}", (x - 1.5, -4, z - 1.5), (3, 13, 3), "ronce", tourne=(-26 * s_(a), 0, 26 * cos(a)), pivot=(x, 0, z))
    M.cube("racines_sol", f"griffe_haut_{i}", (x * .62 - 1, 7.5, z * .62 - 1), (2, 9, 2), "ronce", tourne=(-52 * s_(a), 0, 52 * cos(a)), pivot=(x * .62, 8, z * .62))
    M.cube("racines_sol", f"griffe_epine_{i}", (x * 1.12 - .5, 4, z * 1.12 - .5), (1, 4, 1), "epine", tourne=(60 * s_(a), 0, -60 * cos(a)), pivot=(x * 1.12, 5, z * 1.12))


def plus(nom, u, t):
    if nom == "cast":
        return {"fx_epine*": min(1, max(0, (u - .1) / .3)) if u < .6 else 0}
    return {}


M.en_plus.append(plus)
M.garde.update(torso=(2, 0, 0), head=(-2, 0, 0), arm_right=(-10, 0, 14), arm_left=(-6, 0, -16), forearm_right=(-34, 0, 0), forearm_left=(-26, 0, 0))
M.animer_bipede(lourdeur=.12, penche=5, pas=4.1)
M.incantation("cast", 1.4, main="right")
M.frappe_large("gifle", 1.0)
bas = {"arm_right": (-70, 0, 6), "arm_left": (-70, 0, -6), "forearm_right": (-8, 0, 0), "forearm_left": (-8, 0, 0)}
M._attaque("racines", 1.7, [                                                    # un genou à terre, les deux mains dans le sol
    (0, {}), (.22, {"body@": (0, .4, .6), "torso": (-14, 0, 0), "head": (-10, 0, 0), "arm_right": (-150, 0, 14), "arm_left": (-150, 0, -14), "forearm_right": (-26, 0, 0), "forearm_left": (-26, 0, 0)}, arret),
    (.38, {"body@": (0, -5.6, -1), "torso": (38, 0, 0), "head": (-30, 0, 0), **bas, "pied_right": (0, 0, 2.4, 34), "pied_left": (0, 0, -2.4, 0)}, elan),
    (.74, {"body@": (0, -6, -1), "torso": (41, 0, 0), "head": (-34, 0, 0), **bas, "pied_right": (0, 0, 2.4, 34), "pied_left": (0, 0, -2.4, 0)}), (1, {})], .4)
M._attaque("seve", 1.8, [                                                       # bras ouverts vers le ciel : elle soigne les siens
    (0, {}), (.3, {"body@": (0, -1.6, 0), "torso": (12, 0, 0), "head": (14, 0, 0), "arm_right": (-34, 0, -22), "arm_left": (-34, 0, 22), "forearm_right": (-84, 0, 0), "forearm_left": (-84, 0, 0)}),
    (.52, {"body@": (0, .6, 0), "torso": (-14, 0, 0), "head": (-22, 0, 0), "arm_right": (-140, 0, 44), "arm_left": (-140, 0, -44), "forearm_right": (-12, 0, 0), "forearm_left": (-12, 0, 0)}, arret),
    (.8, {"body@": (0, .5, 0), "torso": (-12, 6, 0), "head": (-20, -6, 0), "arm_right": (-136, 0, 50), "arm_left": (-136, 0, -50), "forearm_right": (-16, 0, 0), "forearm_left": (-16, 0, 0)}), (1, {})], .5)
M.enregistrer(SORTIE / "dryade.bbmodel", ecraser=True)
