"""Méduse : la gorgone, chef de l'île. Buste de femme, corps de serpent, neuf serpents pour cheveux, un arc de corne, et ce regard."""
import math

from commun import SORTIE, arret, cache, dessin, doux, droit, elan, monstre, sin

M = monstre("meduse", 63)
M.flottant(centre=30, epaules=50, ecart_epaules=8.5, tete=54)
G_ = M.groupes
G_["body"]["pivot"][:] = (0, 24, 0)
G_["torso"]["pivot"][:] = (0, 34, 0)
for c, suf in ((1, "_right"), (-1, "_left")):
    G_["arm" + suf]["pivot"][:] = (8.5 * c, 49, 0)
    G_["forearm" + suf]["pivot"][:] = (8.5 * c, 40, 0)
    G_["main" + suf]["pivot"][:] = (8.5 * c, 31, 0)

losange = lambda l, h, k=0: dessin(["".join("e" if (x + y * 2 + k) % 4 == 0 else "." for x in range(l)) for y in range(h)], {"e": ("ecaille", 4)}, ["north", "south", "east", "west", "up"])
# --- le corps de serpent : un tronc dressé, puis la queue qui part en arrière en ondulant
M.cube("body", "hanches", (-6, 27, -5), (12, 8, 10), "ecaille", motifs=losange(12, 8))
M.cube("body", "hanches_ventre", (-4, 26.5, -5.45), (8, 9, 1), "ventre", motifs=dessin(["v" * 8, "." * 8, "." * 8] * 3, {"v": ("ventre", 0)}))
M.cube("body", "tronc_haut", (-6.5, 18, -5.5), (13, 10, 11), "ecaille", gonfle=.1, motifs=losange(13, 10, 1), tourne=(-4, 0, 0))
M.cube("body", "tronc_ventre", (-4.5, 17.5, -6.4), (9, 11, 1), "ventre", tourne=(-4, 0, 0), motifs=dessin(["v" * 9, "." * 9, "." * 9] * 4, {"v": ("ventre", 0)}))
M.cube("body", "ceinture", (-6.6, 32.6, -5.6), (13, 3, 11), "dore", motifs=dessin(["..r...r...r..", ".rrr.rrr.rrr."], {"r": ("rose", 1)}, ["north", "south"]))
M.os("tronc", (0, 19, 0), "body")
M.cube("tronc", "tronc_bas", (-7, 1, -6), (14, 19, 13), "ecaille", motifs=losange(14, 19, 2), tourne=(-10, 0, 0), pivot=(0, 14, .5))
M.cube("tronc", "tronc_bas_ventre", (-5, 3.4, -7.1), (10, 16, 1), "ventre", tourne=(-10, 0, 0), pivot=(0, 14, .5), motifs=dessin(["v" * 10, "." * 10, "." * 10] * 6, {"v": ("ventre", 0)}))
M.os("socle", (0, 7, 2), "root")
M.cube("socle", "socle", (-7.5, 0, -7), (15, 9, 16), "ecaille", motifs=losange(16, 9), dessous=("ventre", 2))
L = [("queue_1", 13, 13, 8), ("queue_2", 12, 13, 7), ("queue_3", 10, 13, 7), ("queue_4", 8, 12, 6), ("queue_5", 6, 11, 5), ("queue_6", 4, 10, 3), ("queue_7", 2, 9, 2)]
z, parent, TOURS = 7., "socle", [62, 46, 40, 40, 38, 30, 20]                        # la queue s'enroule vers sa gauche
for i, (n, l, long, h) in enumerate(L):
    M.os(n, (0, h / 2, z), parent)
    M.cube(n, n, (-l / 2, 0, z - 1), (l, h, long + 1), "ecaille", motifs=losange(max(l, long + 1), h, i), dessous=("ventre", 1), gonfle=-.05 * i)
    if i < 5:
        M.cube(n, n + "_crete", (-1, h - .6, z + 1), (2, 2, long - 3), "verdigris", tourne=(4, 0, 0))
    z, parent = z + long, n
M.cube("queue_7", "sonnette", (-1.5, .2, z - 1), (3, 3, 4), "dore", motifs=dessin(["d.d.", "d.d.", "d.d."], {"d": ("dore", 0)}, ["east", "west", "up"]))

# --- le buste : une étoffe blanche agrafée d'or, des écailles qui remontent sur les flancs
M.cube("torso", "taille", (-4.5, 34, -3.5), (9, 7, 7), "peau_gorgone", gonfle=.1, dessous=("ecaille", 3))
M.cube("torso", "buste", (-6.5, 40, -4), (13, 10, 8), "lin_blanc", motifs=dessin(["....p...p....", ".....ppp.....", "......p......"], {"p": ("peau_gorgone", 2)}))
M.cube("torso", "drape", (-7, 40.6, -4.5), (14, 4, 9), "lin_blanc", gonfle=.15, tourne=(0, 0, 12), franges=1)
M.cube("torso", "echarpe", (-7, 37.6, -4.4), (14, 3, 9), "pourpre", gonfle=.05, tourne=(0, 0, -10), motifs=dessin(["d.d.d.d.d.d.d."], {"d": ("dore", 2)}, ["north", "south", "east", "west"], v=1))
M.paire("torso", "fibule", (4.6, 48.4, -5), (3, 3, 1), "dore", motifs=dessin([".r."], {"r": ("rose", 2)}, v=1))
M.cube("torso", "collier", (-3.5, 48.8, -4.8), (7, 2, 9), "dore", gonfle=.1)
M.cube("torso", "cou", (-2, 49.5, -2), (4, 5, 4), "peau_gorgone", dessous=("ecaille", 1))

# --- la tête
M.cube("head", "visage", (-4.5, 53, -5), (9, 10, 9), "peau_gorgone", motifs=[
    dessin(["nnn...nnn", ".nnn.nnn.", ".........", ".........", ".........", "..rrrrr..", "...i.i..."], {"n": ("nuit", 1), "r": ("petale", 0), "i": ("ivoire", 4)}, v=3), dessin(["e.e", ".e.", "e.e", ".e."], {"e": ("ecaille", 3)}, ["east", "west"], u=3, v=4)])
M.cube("head", "nez", (-.5, 56, -5.8), (1, 3, 1), "peau_gorgone")
M.cube("head", "diademe", (-5, 61, -5.6), (10, 2, 10), "dore", gonfle=.05, motifs=dessin(["....rr....", "...rrrr..."], {"r": ("rose", 2)}))
M.cube("head", "diademe_pointe", (-1.5, 62.4, -5.9), (3, 4, 1), "dore", motifs=dessin([".r.", ".r."], {"r": ("rose", 3)}, v=1))
M.cube("head", "crane", (-4.5, 61, -4), (9, 4, 9), "ecaille", gonfle=.3, motifs=losange(9, 4))
M.os("fx_yeux", (0, 58.5, -5), "head")
M.paire("fx_yeux", "oeil", (1, 58, -5.5), (3, 2, 1), "rose")
M.paire("fx_yeux", "pupille", (2.2, 58, -5.7), (1, 2, 1), "nuit", gonfle=.06)
M.paire("head", "oreille", (4.2, 56.5, -1.5), (4, 2, 1), "peau_gorgone", tourne=(0, 26, 24), pivot=(4.5, 57.5, -1))
M.paire("head", "boucle", (6.4, 53.4, -2.4), (1, 3, 1), "dore")

# --- neuf serpents : deux tronçons chacun, le second traîne
SERPENTS = [(-4, 64, -3.4, 18, 32), (0, 66, -3, 24, 0), (4, 64, -3.4, 18, -32), (-5, 62.6, 1, -10, 84), (-2.6, 66, 1.4, -8, 18), (2.6, 66, 1.4, -8, -18), (5, 62.6, 1, -10, -84), (-3.4, 62, 4.6, -70, 40), (3.4, 62, 4.6, -70, -40)]
for i, (x, y, z, rx, rz) in enumerate(SERPENTS):
    a, b = f"serpent_{i}", f"serpent_{i}_tete"
    lg = 9 if i in (1, 4, 5) else 8
    M.os(a, (x, y, z), "head", rot=(-rx, 0, rz))
    M.cube(a, a, (x - 1.5, y - 1.5, z - 1.5), (3, lg + 1, 3), "ecaille", motifs=losange(3, lg + 1, i))
    M.os(b, (x, y + lg - 1, z), a, rot=(46 if i < 3 else 60 if i < 7 else 84, 0, 0))
    M.cube(b, b + "_cou", (x - 1.5, y + lg - 1.8, z - 1.4), (3, 5, 3), "ecaille", gonfle=-.12, motifs=losange(3, 5, i))
    M.cube(b, b + "_tete", (x - 2, y + lg + 2.4, z - 3.4), (4, 3, 6), "ecaille", tourne=(-62, 0, 0), pivot=(x, y + lg + 3, z), gonfle=.1, dessous=("ventre", 1), motifs=dessin(["r..r"], {"r": ("rose", 3)}, ["north"], v=0))
    M.cube(b, b + "_langue", (x - .5, y + lg + 2.6, z - 6), (1, 1, 3), "petale", tourne=(-62, 0, 0), pivot=(x, y + lg + 3, z))

# --- les bras : bracelets d'or, mains griffues ; l'arc dans la gauche
M.membre("arm", 4, 5, "peau_gorgone", haut=1.5)
M.membre("arm", 5, 5, "lin_blanc", haut=1.6, longueur=3, nom="manche", gonfle=.4, franges=2)
M.membre("forearm", 4, 4, "ecaille", haut=.4, gonfle=.1, motifs=losange(4, 10))
M.membre("forearm", 4, 4, "dore", haut=-5, longueur=8, nom="bracelet", gonfle=.55)
M.membre("main", 4, 4, "peau_gorgone", haut=.8, longueur=3, nom="paume", gonfle=-.1)
for i, (x, z) in enumerate(((6.8, -1.6), (8.1, -1.8), (9.4, -1.4))):
    M.paire("main", f"griffe_{i}", (x, 25.6, z), (1, 4, 1), "nuit", tourne=(12, 0, 0))
M.os("arc", (-8.5, 28.5, 0), "main_left")
for s_, n in ((1, "haut"), (-1, "bas")):                                        # chaque branche : deux tronçons qui se cintrent vers la corde
    y0, y1 = 28.5, 28.5 + s_ * 8.7
    M.cube("arc", f"arc_{n}_1", (-9.5, min(y0 + s_, y0 + s_ * 10), -2), (2, 9, 2), "ivoire", tourne=(16 * s_, 0, 0), pivot=(-8.5, y0, -1), motifs=dessin(["d", "d"], {"d": ("dore", 2)}, ["east", "west", "north", "south"], v=5 if s_ > 0 else 2))
    M.cube("arc", f"arc_{n}_2", (-9.5, min(y1 - s_ * .6, y1 + s_ * 8.4), .5), (2, 9, 2), "ivoire", tourne=(40 * s_, 0, 0), pivot=(-8.5, y1, 1.5), gonfle=-.15)
    M.cube("arc", f"arc_{n}_bout", (-9.5, min(y1 + s_ * 5.4, y1 + s_ * 7.4), 5.6), (2, 2, 4), "dore", gonfle=-.1)
M.cube("arc", "arc_poignee", (-10, 26.5, -2.4), (3, 4, 3), "cuir")
M.cube("arc", "corde", (-9, 13, 7), (1, 31, 1), "lin_blanc", gonfle=-.3)
M.paire("body", "pan_cote", (5.4, 20, -4), (1, 13, 8), "lin_blanc", tourne=(0, 0, 8), pivot=(6, 33, 0), franges=5)
M.os("pan", (0, 33, 5.4), "body", rot=(6, 0, 0))
M.cube("pan", "pan", (-5, 17, 5), (10, 16, 1), "lin_blanc", franges=6, motifs=dessin(["d.d.d.d.d."], {"d": ("dore", 2)}, ["south"], v=2))
M.souple("pan", (0, 17, 6), raideur=50, amorti=6, bornes=(-4, 70))

# --- caché : la flèche, et le rayon du regard
cache(M, "fx_fleche", (8.5, 27, -3), "main_right")
M.cube("fx_fleche", "fleche_fut", (8, 26.5, -16), (1, 1, 18), "ivoire")
M.cube("fx_fleche", "fleche_pointe", (7, 25.5, -20), (3, 3, 5), "rose", tourne=(0, 0, 45))
M.cube("fx_fleche", "fleche_plume", (7, 25.5, -1), (3, 3, 4), "petale", tourne=(0, 0, 45), gonfle=-.4)


# --- tout ce qui ondule tout seul : la queue et les cheveux
def ondule(nom, u, t):
    if nom == "death":
        k = max(0., 1 - u * 1.6)
    else:
        k = 1.
    n = {"idle": 1, "walk": 1}.get(nom, max(1, round(t and 1)))
    q, w = {}, u * n
    force = {"walk": 17, "idle": 6}.get(nom, 7)
    for i in range(7):
        q[f"queue_{i + 1}"] = (0, TOURS[i] * (.28 if nom == "walk" else 1) + k * force * (.5 + .1 * i) * sin(w * (1 if nom == "walk" else 1) - i * .16), 0)
    for i in range(9):
        q[f"serpent_{i}"] = (k * 9 * sin(w * 2 + i * .37), 0, k * 8 * sin(w + i * .61)) if nom != "death" else (k * 9 * sin(w * 4 + i * .37) - 50 * min(1, u * 1.5) * (1 if i < 3 else -1), 0, 0)
        q[f"serpent_{i}_tete"] = (k * 14 * sin(w * 2 + i * .37 - .2), k * 12 * sin(w + i * .43), 0)
    return q


M.en_plus.append(ondule)
M.garde = {"arm_right": (-14, 0, 14), "arm_left": (-26, 0, -14), "forearm_right": (-44, 0, 0), "forearm_left": (-38, 0, 0), "torso": (4, 0, 0), "head": (-2, 0, 0), "arc": (56, 0, 0)}
g = lambda n, x=0, y=0, z=0: M._g(n, x, y, z)
M.animation("idle", 4.0, lambda t: {"body": (1.2 * sin(t / 2), 0, 2.4 * sin(t / 4)), "tronc": (0, 0, -2 * sin(t / 4)), "torso": g("torso", 1.6 * sin(t / 2 + .1), 3 * sin(t / 4), -2 * sin(t / 4 + .1)), "head": g("head", -1.4 * sin(t / 2 + .2), 8 * sin(t / 4 + .1), 0),
                                    "arm_right": g("arm_right", 3 * sin(t / 2 + .2), 0, 2 * sin(t / 4)), "arm_left": g("arm_left", 3 * sin(t / 2 + .3)), "forearm_right": g("forearm_right", 4 * sin(t / 2 + .1))}, boucle=True)
W = 1.4
M.animation("walk", W, lambda t: {"body@": (1.6 * sin(t / W), -.6 + .5 * sin(2 * t / W), 0), "body": (6, 8 * sin(t / W + .2), 5 * sin(t / W)), "tronc": (0, -6 * sin(t / W + .1), -4 * sin(t / W)), "socle@": (1.2 * sin(t / W - .1), 0, 0), "socle": (0, 9 * sin(t / W + .1), 0),
                                  "torso": g("torso", 6, -10 * sin(t / W + .2), -5 * sin(t / W + .1)), "head": g("head", -8, 6 * sin(t / W + .2), 0), "arm_right": g("arm_right", 14 + 6 * sin(t / W)), "arm_left": g("arm_left", 4 - 6 * sin(t / W))}, boucle=True)
bras = lambda ar, fr, al, fl: {"arm_right": ar, "forearm_right": fr, "arm_left": al, "forearm_left": fl}
M._attaque("griffes", 1.3, [                                                    # deux coups de griffes croisés
    (0, {}), (.2, {"body@": (0, 0, 1.6), "torso": g("torso", -8, 34), "head": g("head", 0, -28), **bras((-120, 0, 34), (-40, 0, 0), (-30, 0, -30), (-50, 0, 0))}, arret),
    (.34, {"body@": (0, -2, -4.5), "body": (12, 0, 0), "torso": g("torso", 22, -30), "head": g("head", -20, 26), **bras((-62, 0, -26), (-8, 0, 0), (-60, 0, -40), (-60, 0, 0))}, elan),
    (.46, {"body@": (0, -1.4, -3.4), "body": (8, 0, 0), "torso": g("torso", 8, -40), "head": g("head", -6, 34), **bras((-40, 0, -30), (-16, 0, 0), (-128, 0, -34), (-40, 0, 0))}, arret),
    (.6, {"body@": (0, -2.4, -6), "body": (15, 0, 0), "torso": g("torso", 26, 28), "head": g("head", -24, -24), **bras((10, 0, 26), (-30, 0, 0), (-60, 0, 28), (-8, 0, 0))}, elan), (.74, {"body@": (0, -2, -5), "body": (12, 0, 0), "torso": g("torso", 22, 30), "head": g("head", -20, -26), **bras((10, 0, 24), (-30, 0, 0), (-50, 0, 28), (-14, 0, 0))}), (1, {})], (.33, .59))
tours = lambda a: {f"queue_{i + 1}": (0, a, 0) for i in range(7)}
droite = {f"queue_{i + 1}": (0, -TOURS[i] + 6, 0) for i in range(7)}
M._attaque("queue", 1.5, [                                                      # elle pivote, la queue déployée fauche tout autour
    (0, {}), (.28, {"root": (0, 50, 0), "body@": (0, 3, 0), "torso": g("torso", -6, -34), "head": g("head", 0, -20), **bras((-60, 0, 50), (-30, 0, 0), (-60, 0, -50), (-30, 0, 0)), **{f"queue_{i + 1}": (0, 6, 0) for i in range(7)}}, arret),
    (.4, {"root": (0, 20, 0), "body@": (0, 3.4, 0), "torso": g("torso", -4, -36), "head": g("head", 0, -22), **bras((-64, 0, 54), (-30, 0, 0), (-64, 0, -54), (-30, 0, 0)), **droite}),
    (.74, {"root": (0, -290, 0), "body@": (0, 1, 0), "torso": g("torso", 8, 30), "head": g("head", 0, 20), **bras((-50, 0, 60), (-20, 0, 0), (-50, 0, -60), (-20, 0, 0)), **droite}, doux), (.86, {"root": (0, -340, 0), "torso": g("torso", 6, 14), **{f"queue_{i + 1}": (0, -TOURS[i] * .5, 0) for i in range(7)}}, arret), (1, {"root": (0, -360, 0)})], .55)
vise = bras((-84, 26, 0), (-104, 0, 0), (-90, 0, 4), (0, 0, 0))
M._attaque("tir", 1.7, [                                                        # bande l'arc, retient, lâche
    (0, {}), (.24, {"body": (0, 28, 0), "torso": g("torso", -4, 30), "head": g("head", 0, -54), **bras((-80, 0, 0), (-20, 0, 0), (-90, 0, 4), (0, 0, 0)), "arc": (90, 0, 0)}), (.48, {"body": (0, 30, 0), "torso": g("torso", -8, 34), "head": g("head", 0, -60), **vise, "arc": (90, 0, 0)}, arret),
    (.6, {"body": (0, 30, 0), "torso": g("torso", -9, 35), "head": g("head", 0, -61), **vise, "arc": (90, 0, 0)}), (.66, {"body": (0, 30, 0), "torso": g("torso", -4, 30), "head": g("head", 0, -56), **bras((-70, 60, 0), (-80, 0, 0), (-88, 0, 4), (0, 0, 0)), "arc": (90, 0, 0)}, elan),
    (.8, {"body": (0, 26, 0), "torso": g("torso", -2, 26), "head": g("head", 0, -48), **bras((-56, 50, 10), (-60, 0, 0), (-84, 0, 4), (-4, 0, 0)), "arc": (86, 0, 0)}), (1, {})], .62)
haut = lambda x, f: bras((x, 0, 44), (f, 0, 0), (x, 0, -44), (f, 0, 0))
M._attaque("regard", 3.4, [                                                     # se cache les yeux, puis se dresse et regarde
    (0, {}), (.1, {"body@": (0, -4, 1), "torso": g("torso", 26), "head": g("head", 30), **bras((-118, 0, -34), (-96, 0, 0), (-118, 0, 34), (-96, 0, 0)), "fx_yeux*": .3}), (.26, {"body@": (0, -5, 1.4), "torso": g("torso", 30), "head": g("head", 34), **bras((-122, 0, -36), (-98, 0, 0), (-122, 0, 36), (-98, 0, 0)), "fx_yeux*": .3}),
    (.34, {"body@": (0, 7, -1), "torso": g("torso", -14), "head": g("head", 6), **haut(-40, -50), "fx_yeux*": 1.9}, elan), (.4, {"body@": (0, 8, -1), "torso": g("torso", -10), "head": g("head", 8), **haut(-46, -40), "fx_yeux*": 1.7}, arret),
    (.62, {"body@": (0, 7.4, -1), "torso": g("torso", -8, 5), "head": g("head", 8), **haut(-42, -44), "fx_yeux*": 1.9}), (.86, {"body@": (0, 7.6, -1), "torso": g("torso", -9, -5), "head": g("head", 8), **haut(-46, -40), "fx_yeux*": 1.7}), (1, {})], .36)
M._attaque("appel", 2.0, [                                                      # frappe le sol de ses deux paumes : les ronces montent
    (0, {}), (.3, {"body@": (0, 4, 1), "torso": g("torso", -20), "head": g("head", -14), **bras((-168, 0, 18), (-20, 0, 0), (-168, 0, -18), (-20, 0, 0))}, arret), (.42, {"body@": (0, 4.6, 1.4), "torso": g("torso", -23), "head": g("head", -16), **bras((-172, 0, 18), (-24, 0, 0), (-172, 0, -18), (-24, 0, 0))}),
    (.54, {"body@": (0, -10, -3), "body": (34, 0, 0), "torso": g("torso", 34), "head": g("head", -46), **bras((-80, 0, 10), (-4, 0, 0), (-80, 0, -10), (-4, 0, 0))}, elan), (.74, {"body@": (0, -10.4, -3), "body": (35, 0, 0), "torso": g("torso", 35), "head": g("head", -47), **bras((-78, 0, 10), (-6, 0, 0), (-78, 0, -10), (-6, 0, 0))}), (1, {})], .54)
yeux = bras((-122, 0, -36), (-100, 0, 0), (-122, 0, 36), (-100, 0, 0))
M.par_cles("aveuglee", 3.0, [                                                   # un bouclier lui renvoie son regard : elle se cache les yeux et vacille
    (0, {}), (.18, {"body@": (0, 4, 3), "torso": g("torso", -24, 10), "head": g("head", -30, 16), **bras((-90, 0, 50), (-60, 0, 0), (-90, 0, -50), (-60, 0, 0)), "fx_yeux*": .4}, arret), (.6, {"body@": (0, -3, 2), "body": (6, 0, 8), "torso": g("torso", 22, 10), "head": g("head", 30, -10), **yeux, "fx_yeux*": .2}),
    (1.2, {"body@": (0, -4, 2), "body": (6, 0, -8), "torso": g("torso", 26, -12), "head": g("head", 34, 12), **yeux, "fx_yeux*": .2}), (1.8, {"body@": (0, -3.4, 2), "body": (6, 0, 7), "torso": g("torso", 24, 10), "head": g("head", 32, -10), **yeux, "fx_yeux*": .2}),
    (2.4, {"body@": (0, -3, 1), "body": (4, 0, -3), "torso": g("torso", 18, -4), "head": g("head", 24, 6), **yeux, "fx_yeux*": .4}), (3.0, {})])
M.impacts["aveuglee"] = [2]
M.par_cles("death", 3.0, [                                                      # elle croise son propre regard : se cache, se tord, s'écroule
    (0, {}), (.35, {"body@": (0, 5, 2), "torso": g("torso", -20, 14), "head": g("head", -26, 20), **bras((-60, 0, 60), (-30, 0, 0), (-60, 0, -60), (-30, 0, 0)), "fx_yeux*": 2}, arret),
    (.9, {"body@": (0, 2, 2), "torso": g("torso", 6, -16), "head": g("head", 26, -14), **bras((-120, 0, -34), (-100, 0, 0), (-120, 0, 34), (-100, 0, 0)), "fx_yeux*": 1.2}), (1.4, {"body@": (0, 1, 2), "torso": g("torso", 12, 12), "head": g("head", 30, 10), **bras((-122, 0, -34), (-104, 0, 0), (-122, 0, 34), (-104, 0, 0)), "fx_yeux*": .8}),
    (2.1, {"body": (76, 0, 12), "body@": (0, -17, -6), "tronc": (-30, 0, 0), "torso": g("torso", 6, 10), "head": g("head", 0, 30), **bras((-164, 0, 24), (-14, 0, 0), (-150, 0, -40), (-20, 0, 0)), "arc": (100, 0, 0), "fx_yeux*": .2}, elan),
    (2.3, {"body": (71, 0, 12), "body@": (0, -16, -6), "tronc": (-28, 0, 0), "torso": g("torso", 3, 10), "head": g("head", -6, 30), **bras((-160, 0, 24), (-14, 0, 0), (-146, 0, -40), (-20, 0, 0)), "arc": (96, 0, 0), "fx_yeux*": 0}, arret),
    (2.5, {"body": (76, 0, 12), "body@": (0, -17, -6), "tronc": (-30, 0, 0), "torso": g("torso", 6, 10), "head": g("head", 0, 32), **bras((-164, 0, 24), (-14, 0, 0), (-150, 0, -40), (-20, 0, 0)), "arc": (100, 0, 0), "fx_yeux*": 0}),
    (3.0, {"body": (76, 0, 12), "body@": (0, -17, -6), "tronc": (-30, 0, 0), "torso": g("torso", 6, 10), "head": g("head", 0, 32), **bras((-164, 0, 24), (-14, 0, 0), (-150, 0, -40), (-20, 0, 0)), "arc": (100, 0, 0), "fx_yeux*": 0})], tenir=True)
M.enregistrer(SORTIE / "meduse.bbmodel", ecraser=True)
