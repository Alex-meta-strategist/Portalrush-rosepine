"""Ronce : une rose carnivore plantée dans le sol. Une tige qui se balance, une gueule en pétales, deux fouets d'épines."""
from math import cos, pi, sin as s_

from commun import SORTIE, arret, dessin, doux, droit, elan, monstre, sin

M = monstre("ronce", 34)
M.flottant(centre=3, epaules=8, ecart_epaules=8, tete=32)
g = M.groupes
g["body"]["pivot"][:] = (0, 3, 0)
g["torso"]["pivot"][:] = (0, 16, 1)
for c, suf in ((1, "_right"), (-1, "_left")):                                   # les deux fouets partent du pied et montent
    g["arm" + suf]["parent"] = "root"
    g["arm" + suf]["pivot"][:] = (7 * c, 3, 0)
    g["forearm" + suf]["pivot"][:] = (7 * c, 15, 0)
    g["main" + suf]["pivot"][:] = (7 * c, 27, 0)
M.ordre = ["root", "body", "torso", "head", "arm_right", "forearm_right", "main_right", "arm_left", "forearm_left", "main_left"]
for c, suf in ((1, "_right"), (-1, "_left")):
    M.os("bout" + suf, (7 * c, 38, 0), "main" + suf)

# la motte et les racines
M.cube("root", "motte", (-7, -1, -7), (14, 4, 14), "terre", dessus=("feuille_sombre", 1))
M.cube("root", "motte_haut", (-5, 2, -5), (10, 2, 10), "terre", dessus=("feuille_sombre", 1), tourne=(0, 45, 0))
for i in range(6):
    a = 2 * pi * i / 6 + .3
    M.cube("root", f"racine_{i}", (-1.5, -.6, 4), (3, 3, 9), "ronce", tourne=(14, 60 * i + 18, 0), pivot=(0, 1.5, 0))
    M.cube("root", f"racine_epine_{i}", (-.5, 1.6, 8.5), (1, 3, 1), "epine", tourne=(14, 60 * i + 18, 0), pivot=(0, 1.5, 0))

# la tige en trois tronçons
def epines(groupe, nom, x, y0, y1, z, demi, pas=4):
    n = int((y1 - y0) / pas)
    for i in range(n):
        a = 137 * i
        M.cube(groupe, f"{nom}_{i}", (x - .5, y0 + i * pas, z + demi - .4), (1, 1, 3), "epine", tourne=(-24, a, 0), pivot=(x, y0 + i * pas + .5, z))
M.cube("body", "tige_1", (-3, 2, -2), (6, 15, 6), "ronce")
epines("body", "epine_1", 0, 6, 16, 1, 3)
M.paire("body", "feuille_basse", (3, 8, -2), (7, 1, 4), "feuille", tourne=(0, 14, 24), pivot=(3, 8.5, 0))
M.cube("torso", "tige_2", (-2.5, 15.5, -1.5), (5, 14, 5), "ronce")
epines("torso", "epine_2", 0, 18, 29, 1, 2.5)
M.paire("torso", "feuille_haute", (2, 23, -1), (6, 1, 4), "feuille", tourne=(0, -16, 30), pivot=(2, 23.5, 1))
M.cube("head", "tige_3", (-2, 28, -2), (4, 6, 5), "ronce")

# la fleur, tournée vers l'avant : sépales, gueule, quatre grands pétales articulés et une corolle derrière
M.cube("head", "calice", (-4, 29, -4), (8, 8, 4), "feuille_sombre", gonfle=.3)
for i in range(5):
    M.cube("head", f"sepale_{i}", (-1.5, 36.5, -3), (3, 6, 1), "feuille", tourne=(24, 0, 72 * i + 10), pivot=(0, 33, -2))
M.cube("head", "corolle", (-6, 27, -6), (12, 12, 3), "petale", motifs=dessin(["d..........d", ".d........d.", "..d......d.."], {"d": ("petale", 0)}, ["north", "south"], v=4))
M.cube("head", "corolle_biais", (-5.5, 27.5, -5.6), (11, 11, 2), "petale", tourne=(0, 0, 45))
M.cube("head", "gorge", (-4, 29, -7), (8, 8, 2), "nuit")
M.os("fx_gorge", (0, 33, -7), "head")
M.cube("fx_gorge", "gorge_lueur", (-2.5, 30.5, -7.4), (5, 5, 1), "rose")
for nom, angle in (("petale_haut", 0), ("petale_droit", -90), ("petale_bas", 180), ("petale_gauche", 90)):
    r = angle * pi / 180
    dx, dy = -s_(r), cos(r)
    M.os(nom, (5.4 * dx, 33 + 5.4 * dy, -6), "head", rot=(0, 0, angle))
    p = (5.4 * dx, 33 + 5.4 * dy, -6)
    M.cube(nom, nom, (p[0] - 5, p[1] - 1, p[2] - 9), (10, 2, 10), "petale", dessous=("petale_clair", 1))
    M.cube(nom, nom + "_bout", (p[0] - 3.5, p[1] - 1.4, p[2] - 12), (7, 2, 4), "petale", dessous=("petale_clair", 1))
    for i, x in enumerate((-4, -1.6, .8, 3)):
        M.cube(nom, f"{nom}_dent_{i}", (p[0] + x, p[1] - 3.4, p[2] - 8.6 - (i in (1, 2)) * 2), (1, 3, 1), "ivoire")

# les fouets : quatre tronçons de plus en plus fins
for c, suf in ((1, "_right"), (-1, "_left")):
    x = 7 * c
    for n, y0, y1, l in (("arm", 2, 15, 4), ("forearm", 14.6, 27, 3), ("main", 26.6, 38, 3.02), ("bout", 37.6, 47, 2)):
        h = int(round(y1 - y0))
        M.cube(n + suf, f"fouet_{n}{suf}", (x - l / 2, y0, -l / 2), (int(l), h, int(l)), "ronce", gonfle=-.12 if n == "main" else 0, dessus=("epine", 4) if n == "bout" else None)
        epines(n + suf, f"fouet_epine_{n}{suf}", x, y0 + 2, y1, 0, l / 2, 4)
    M.cube("bout" + suf, "crochet" + suf, (x - .5, 45.7, -3.4), (1, 2, 4), "epine")

# petits réglages : la gueule est entrouverte au repos, les fouets en point d'interrogation
P = ("petale_haut", "petale_droit", "petale_bas", "petale_gauche")
gueule = lambda x: {n: (-x, 0, 0) for n in P}                                    # négatif : le pétale s'ouvre vers l'extérieur
REPOS = {"body": (-10, 0, 0), "torso": (24, 0, 0), "head": (-10, 0, 0), "arm_right": (-16, 0, -34), "forearm_right": (26, 0, 14), "main_right": (46, 0, 12), "bout_right": (50, 0, 0),
         "arm_left": (-20, 0, 36), "forearm_left": (32, 0, -16), "main_left": (42, 0, -10), "bout_left": (46, 0, 0), **gueule(12)}
M.garde = dict(REPOS)
G = lambda n, x=0, y=0, z=0: tuple(a + b for a, b in zip(REPOS[n], (x, y, z)))


def vie(d, force=1.):
    def f(t):
        u = t / d
        q = {"body": G("body", 2.5 * force * sin(2 * u), 0, 5 * force * sin(u)), "torso": G("torso", 3 * force * sin(2 * u + .1), 0, 4 * force * sin(u + .12)), "head": G("head", -4 * force * sin(2 * u + .2), 9 * force * sin(u + .1), 3 * sin(u + .3)), "fx_gorge*": 1 + .1 * sin(2 * u)}
        for c, s, dec in ((1, "_right", 0), (-1, "_left", .35)):
            for n, a, r in (("arm", 5, 0), ("forearm", 8, .1), ("main", 12, .2), ("bout", 16, .3)):
                q[n + s] = G(n + s, a * force * sin(u + dec + r), 0, a * .5 * force * sin(u + dec + r + .25))
        for i, n in enumerate(P):
            q[n] = G(n, -5 * (1 + sin(2 * u + .05 * i)) / 2)
        return q
    return f


M.animation("idle", 3.6, vie(3.6), boucle=True)
M.animation("walk", 2.4, vie(2.4, 1.3), boucle=True)
M._attaque("morsure", 1.1, [                                                    # recule, s'ouvre en grand, se détend, claque
    (0, {}), (.3, {"body": (-24, 0, 0), "torso": (-8, 0, 0), "head": (24, 0, 0), **gueule(20)}, arret), (.4, {"body": (-26, 0, 0), "torso": (-12, 0, 0), "head": (22, 0, 0), **gueule(58)}),
    (.52, {"body": (44, 0, 0), "torso": (52, 0, 0), "head": (-84, 0, 0), **gueule(54)}, elan), (.58, {"body": (46, 0, 0), "torso": (52, 0, 0), "head": (-82, 0, 0), **gueule(-6)}, droit),
    (.7, {"body": (42, 0, 4), "torso": (48, 0, 5), "head": (-78, 10, 10), **gueule(-4)}), (1, {})], .56)
droite = {"arm_left": G("arm_left", -8), "body": (-12, 14, 0)}
M._attaque("fouet", 1.3, [                                                      # le fouet part loin derrière, puis claque droit devant
    (0, {}), (.36, {"arm_right": (-34, 0, -10), "forearm_right": (-22, 0, 0), "main_right": (-6, 0, 0), "bout_right": (26, 0, 0), "torso": (12, 26, 0), "head": (0, -20, 0), **droite}, arret),
    (.44, {"arm_right": (-38, 0, -10), "forearm_right": (-26, 0, 0), "main_right": (-10, 0, 0), "bout_right": (20, 0, 0), "torso": (10, 28, 0), "head": (0, -22, 0), **droite}),
    (.55, {"arm_right": (66, 0, 4), "forearm_right": (18, 0, 0), "main_right": (-14, 0, 0), "bout_right": (-30, 0, 0), "torso": (34, -18, 0), "head": (-22, 14, 0), "body": (6, -10, 0)}, elan),
    (.6, {"arm_right": (78, 0, 4), "forearm_right": (8, 0, 0), "main_right": (4, 0, 0), "bout_right": (6, 0, 0), "torso": (36, -20, 0), "head": (-24, 16, 0), "body": (8, -12, 0)}, droit),
    (.74, {"arm_right": (74, 0, 0), "forearm_right": (8, 0, 0), "main_right": (-6, 0, 0), "bout_right": (-10, 0, 0), "torso": (32, -14, 0), "head": (-20, 12, 0)}), (1, {})], .58)
M._attaque("tournoiement", 1.5, [                                               # les deux fouets balaient tout autour
    (0, {}), (.34, {"body": (-6, 40, 0), "torso": (16, 40, 0), "head": (0, -60, 0), "arm_right": (0, 0, -62), "forearm_right": (0, 0, -18), "main_right": (0, 0, -8), "bout_right": (0, 0, 0), "arm_left": (0, 0, 62), "forearm_left": (0, 0, 18), "main_left": (0, 0, 8), "bout_left": (0, 0, 0), "root": (0, 60, 0)}, arret),
    (.62, {"body": (-4, -40, 0), "torso": (22, -30, 0), "head": (-6, 50, 0), "arm_right": (0, 0, -80), "forearm_right": (0, 0, -8), "main_right": (0, 0, 4), "bout_right": (0, 0, 8), "arm_left": (0, 0, 80), "forearm_left": (0, 0, 8), "main_left": (0, 0, -4), "bout_left": (0, 0, -8), "root": (0, -250, 0)}, doux),
    (.78, {"arm_right": (0, 0, -70), "forearm_right": (0, 0, -20), "main_right": (0, 0, -10), "bout_right": (0, 0, 0), "arm_left": (0, 0, 70), "forearm_left": (0, 0, 20), "main_left": (0, 0, 10), "bout_left": (0, 0, 0), "root": (0, -330, 0)}, arret), (1, {"root": (0, -360, 0)})], .5)
tasse = {"arm_right": (0, 0, 0), "forearm_right": (0, 0, 0), "main_right": (0, 0, 0), "bout_right": (0, 0, 0), "arm_left": (0, 0, 0), "forearm_left": (0, 0, 0), "main_left": (0, 0, 0), "bout_left": (0, 0, 0), "body": (0, 0, 0), "torso": (0, 0, 0), "head": (0, 0, 0), **gueule(-8)}
M._attaque("spawn", 1.4, [(0, {"root@": (0, -52, 0), **tasse}), (.42, {"root@": (0, 1.5, 0), **tasse}, arret), (.56, {"root@": (0, 0, 0), **tasse}), (.76, {**gueule(50), "head": (-24, 0, 0), "torso": (6, 0, 0)}, arret), (1, {})], .42)
mou = {"arm_right": (30, 0, -88), "forearm_right": (0, 0, -8), "main_right": (0, 0, 0), "bout_right": (0, 0, 0), "arm_left": (20, 0, 86), "forearm_left": (0, 0, 6), "main_left": (0, 0, 0), "bout_left": (0, 0, 0)}
M.par_cles("death", 2.0, [                                                      # elle se redresse, fane, et tombe
    (0, {}), (.3, {"body": (-20, 0, 6), "torso": (-14, 0, 8), "head": (-34, 14, 0), **gueule(64), "arm_right": (0, 0, -50), "arm_left": (0, 0, 50)}, arret), (.6, {"body": (-16, 0, 8), "torso": (-6, 0, 10), "head": (-20, 10, 0), **gueule(50), "arm_right": (10, 0, -60), "arm_left": (10, 0, 60)}),
    (1.15, {"body": (50, 0, 6), "torso": (28, 0, 4), "head": (-34, 10, 0), **gueule(8), **mou, "fx_gorge*": .5}, elan), (1.3, {"body": (45, 0, 6), "torso": (26, 0, 4), "head": (-40, 10, 0), **gueule(14), **mou, "fx_gorge*": .2}, arret),
    (1.5, {"body": (50, 0, 6), "torso": (28, 0, 4), "head": (-32, 12, 0), **gueule(-4), **mou, "fx_gorge*": 0}), (2.0, {"body": (51, 0, 6), "torso": (28, 0, 4), "head": (-32, 12, 0), **gueule(-8), **mou, "fx_gorge*": 0})], tenir=True)
M.enregistrer(SORTIE / "ronce.bbmodel", ecraser=True)
