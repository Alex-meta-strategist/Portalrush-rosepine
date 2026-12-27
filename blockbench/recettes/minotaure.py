"""Minotaure : une masse d'épaules et de cornes, un anneau d'or, une hache à deux lames. Il gratte le sol avant de charger."""
from commun import SORTIE, arret, dessin, doux, droit, elan, monstre, sin

M = monstre("minotaure", 47)
M.bipede(hanches=21, epaules=41, ecart_epaules=12, ecart_jambes=5, coude=29.5, main=18, tete=41, taille=24)
M.groupes["head"]["pivot"][:] = (0, 41, -5)                                       # la tête part de l'avant, sous la bosse du garrot

# le corps : taille étroite, poitrail énorme, garrot en crinière
M.cube("body", "bassin", (-6, 18, -4), (12, 6, 8), "pelage")
M.cube("body", "ceinture", (-6.5, 21, -4.5), (13, 3, 9), "cuir", gonfle=.2)
M.cube("body", "boucle", (-3, 20, -5.6), (6, 5, 1), "bronze", motifs=dessin(["v....v", "vv..vv", ".vvvv.", ".v..v.", "..vv.."], {"v": ("verdigris", 3)}))
M.cube("torso", "ventre", (-6, 24, -4), (12, 9, 8), "pelage", dessous=("mufle", 1))
M.cube("torso", "poitrail", (-10, 31, -6), (20, 11, 13), "pelage", dessus=("criniere", 4), motifs=dessin(["....mm........mm....", "...mmmm......mmmm...", "....mmmm....mmmm....", ".....mmm....mmm....."], {"m": ("mufle", 1)}, v=5))
M.cube("torso", "garrot", (-7, 39, -3), (14, 7, 11), "criniere", gonfle=.3, tourne=(-14, 0, 0), franges=1)
M.cube("torso", "garrot_haut", (-4, 44, 0), (8, 4, 8), "criniere", gonfle=.2, tourne=(-20, 0, 0))
M.cube("torso", "baudrier", (-10.5, 30, -6.5), (3, 16, 14), "cuir", gonfle=.1, tourne=(0, 0, -44), pivot=(0, 37, 0), motifs=dessin(["b", ".", "b", ".", "b", ".", "b"], {"b": ("dore", 2)}, u=1, v=2))

# la tête : front large, mufle clair, anneau, cornes en trois morceaux
M.cube("head", "cou", (-5, 36, -7), (10, 9, 6), "criniere", gonfle=.2)
M.cube("head", "crane", (-5, 38, -15), (10, 9, 9), "pelage", dessus=("criniere", 2))
M.cube("head", "museau", (-3.5, 35.5, -21), (7, 6, 7), "mufle", motifs=[dessin(["n.....n", "nn...nn", ".......", "ccccccc"], {"n": ("nuit", 0), "c": ("mufle", 0)}, v=1)])
M.cube("head", "machoire", (-3, 33.4, -19.4), (6, 3, 7), "pelage", dessous=("criniere", 1))
M.cube("head", "barbiche", (-1.5, 30, -18), (3, 5, 2), "criniere", franges=3)
M.cube("head", "chanfrein", (-2, 40.4, -20.2), (4, 2, 6), "pelage", tourne=(22, 0, 0))
M.cube("head", "arcade", (-5.4, 43, -15.8), (11, 2, 3), "criniere")
M.cube("head", "anneau", (-1.5, 32.6, -21.9), (3, 4, 1), "dore", motifs=dessin([".", "."], {}, u=1, v=1))
M.os("fx_yeux", (0, 42, -15), "head")
M.paire("fx_yeux", "oeil", (2.6, 41.4, -15.4), (2, 2, 1), "rose")
M.paire("head", "oreille", (5, 41, -11), (6, 3, 2), "pelage", tourne=(0, 18, -14), pivot=(5, 42.5, -10))
M.paire("head", "corne_1", (4.4, 43.6, -13.4), (8, 5, 5), "ivoire", tourne=(0, 0, 12), pivot=(5, 46, -11))
M.paire("head", "corne_2", (11, 45, -16.6), (4, 4, 9), "ivoire", tourne=(12, 22, 0), pivot=(12.4, 47, -11.6), gonfle=.1)
M.paire("head", "corne_3", (8.4, 46.6, -27), (3, 3, 10), "ivoire", tourne=(44, -14, 0), pivot=(9.6, 48.4, -19))
M.paire("head", "bague_corne", (6.8, 43, -14), (2, 6, 6), "bronze", tourne=(0, 0, 12), pivot=(5, 46, -11), gonfle=.1)
M.cube("head", "toupet", (-3, 45.4, -16), (6, 4, 5), "criniere", franges=2, gonfle=.2)

# les bras : l'épaule gauche porte une plaque de bronze verdi
M.membre("arm", 8, 9, "pelage", haut=3)
M.membre("arm", 6, 7, "criniere", haut=4, longueur=2, nom="epaule_poil", gonfle=1.7, franges=2)
M.cube("arm_left", "spalliere", (-18.2, 38, -6), (9, 7, 12), "verdigris", gonfle=.2, tourne=(0, 0, 10), motifs=dessin(["b..........b", ".b........b.", "..bbbbbbbb.."], {"b": ("bronze", 3)}, ["west"], v=2))
M.cube("arm_left", "spalliere_bord", (-19, 36.4, -6.5), (9, 2, 13), "bronze", gonfle=.2, tourne=(0, 0, 10))
M.cube("arm_left", "spalliere_corne", (-18.4, 44, -1.5), (3, 6, 3), "ivoire", tourne=(0, 0, 34))
M.membre("forearm", 7, 7, "pelage", haut=1)
M.membre("forearm", 7, 7, "bronze", haut=-3, longueur=7, nom="brassard", gonfle=.65, motifs=dessin(["v.v.v.v", ".v.v.v."], {"v": ("verdigris", 2)}, ["north", "south", "east", "west"], v=1))
M.membre("main", 6, 7, "sabot", haut=1, longueur=5, nom="poing")

# la hache : deux lames en croissant
M.os("labrys", (12, 16, 0), "main_right")
M.cube("labrys", "manche", (11, 15, -24), (2, 2, 38), "bois_sombre")
M.cube("labrys", "poignee", (10.5, 14.5, -4), (3, 3, 10), "cuir", gonfle=.1)
M.cube("labrys", "pommeau", (10, 14, 12), (4, 4, 3), "bronze")
M.cube("labrys", "moyeu", (10, 13, -23), (4, 6, 6), "bronze", motifs=dessin([".vv.", "v..v", ".vv."], {"v": ("rose", 1)}, ["east", "west"], v=1))
M.cube("labrys", "pointe", (11, 15, -29.4), (2, 2, 6), "fil", gonfle=-.15)
for s, n in ((1, "haut"), (-1, "bas")):
    Y = 16
    M.cube("labrys", f"lame_{n}_racine", (11, min(Y + s * 3, Y + s * 8), -23), (2, 5, 6), "acier")
    M.cube("labrys", f"lame_{n}", (11, min(Y + s * 7, Y + s * 12), -26), (2, 5, 12), "acier", gonfle=-.2, motifs=dessin(["v.........v", ".v.......v."], {"v": ("verdigris", 1)}, ["east", "west"], v=1))
    M.cube("labrys", f"tranchant_{n}", (11, min(Y + s * 11.6, Y + s * 13.6), -28), (2, 2, 16), "fil", gonfle=-.35)
    M.cube("labrys", f"croc_{n}_avant", (11, min(Y + s * 8.4, Y + s * 12.4), -28.6), (2, 4, 2), "fil", gonfle=-.3)
    M.cube("labrys", f"croc_{n}_arriere", (11, min(Y + s * 8.4, Y + s * 12.4), -13.4), (2, 4, 2), "fil", gonfle=-.3)

# les jambes : cuisses de bœuf, sabots fendus
M.membre("leg", 8, 9, "pelage", haut=2)
M.membre("shin", 6, 6, "criniere", haut=1, bas=1)
M.membre("shin", 7, 7, "criniere", haut=-4, longueur=9, nom="fanon", gonfle=.4, franges=2)
M.pied("foot", 7, 9, "sabot", hauteur=4, talon=3.5, motifs=dessin(["n", "n", "n", "n"], {"n": ("nuit", 0)}, u=3))
cle = ["dddddddd", "........", "d.dddd.d", "d.d..d.d", "d.dd.d.d", "d....d.d", "dddddd.d"]
for nom, z, s in (("pan_avant", -5.4, -1), ("pan_arriere", 4.4, 1)):
    M.os(nom, (0, 21.5, z + .5), "body")
    M.cube(nom, nom, (-4, 5, z), (8, 14, 1), "pourpre", gonfle=.1, franges=3, motifs=dessin(cle, {"d": ("dore", 2)}, ["north", "south"], v=3))
    M.pan(nom, s)
M.os("queue", (0, 23, 5), "body", rot=(20, 0, 0))
M.cube("queue", "queue", (-1, 11, 4), (2, 12, 2), "pelage")
M.cube("queue", "queue_touffe", (-1.5, 7, 3.5), (3, 6, 3), "criniere", franges=2, gonfle=.2)
M.souple("queue", (0, 8, 5), raideur=40, amorti=4, bornes=(-10, 80))

M.garde.update(torso=(9, 0, 0), head=(-5, 0, 0), arm_right=(-20, 0, 9), arm_left=(-16, 0, -12), forearm_right=(-30, 0, 0), forearm_left=(-34, 0, 0))
M.tient("labrys", repos=6)
M.animer_bipede(lourdeur=.7, penche=8, pas=3.8)
M.frappe_haute("cleave", 1.4)
M.frappe_large("swing", 1.4)
g = M.taille
E_ = {"arm_right": (30, 0, 24), "arm_left": (26, 0, -26), "forearm_right": (-50, 0, 0), "forearm_left": (-46, 0, 0), "labrys": (-30, 0, 0)}
gratte = lambda x: {"body@": (0, -2.2 * g, 1.4 * g), "torso": (36, 0, 0), "head": (6 + x * .2, 0, 0), **E_, "pied_right": (0, .8 if x else 0, x, 14 if x else 0), "pied_left": (0, 0, -2 * g, 0)}
D, cles = 2.3, [(0, {}), (.14, gratte(1.5), arret), (.24, gratte(4.6)), (.34, gratte(-1.2)), (.46, gratte(4.8)), (.6, {**gratte(-1), "body@": (0, -3 * g, 2.6 * g), "head": (14, 0, 0)}, doux)]
T0, T1, R = .7, 1.85, .4                                                          # la course : quatre foulées et demie, tête en avant
import math
i, n = 0, 24
for i in range(n + 1):
    t = T0 + (T1 - T0) * i / n
    p = (t - T0) / R
    cles.append((t, {"body@": (0, -1.6 * g + 1.1 * g * math.sin(4 * math.pi * p), -1.4 * g), "body": (0, 4 * math.sin(2 * math.pi * p), 0), "torso": (46, 0, 0), "head": (4 + 3 * math.sin(4 * math.pi * p), 0, 0), "arm_right": (38 + 8 * math.sin(2 * math.pi * p), 0, 26), "arm_left": (36 - 8 * math.sin(2 * math.pi * p), 0, -28),
                     "forearm_right": (-46, 0, 0), "forearm_left": (-44, 0, 0), "labrys": (-34, 0, 0), "pied_right": M._pas(p, 6.6 * g, 5 * g, .42), "pied_left": M._pas(p + .5, 6.6 * g, 5 * g, .42)}, droit))
cles += [(1.98, {"body@": (0, -.8 * g, 1.8 * g), "torso": (-4, 0, 0), "head": (-26, 0, 0), "arm_right": (-20, 0, 40), "arm_left": (-20, 0, -44), "pied_right": (0, 0, -4 * g, -16), "pied_left": (0, 0, -1.6 * g, -10)}, arret), (2.1, {"body@": (0, -1.4 * g, .6 * g), "torso": (20, 0, 0), "head": (-10, 0, 0)}), (D, {})]
M.par_cles("charge", D, cles)
M.impacts["charge"] = [14, 37]
tourne_ = lambda a, b: {"body@": (a, -2.4 * g, 1.6 * g), "body": (0, 0, b), "torso": (18, b * 2, 0), "head": (20, -b * 3, b * 2), "arm_right": (-6, 0, 24), "arm_left": (4, 0, -22), "forearm_right": (-20, 0, 0), "forearm_left": (-24, 0, 0), "labrys": (10, 0, 0), "pied_right": (1, 0, 2 * g, 0), "pied_left": (-1, 0, -2 * g, 0)}
M.par_cles("sonne", 2.6, [(0, {"torso": (44, 0, 0), "head": (4, 0, 0), "body@": (0, -1.6 * g, -1.4 * g)}), (.12, {"body@": (0, -.6 * g, 3.4 * g), "torso": (-16, 0, 0), "head": (-34, 14, 0), "arm_right": (-40, 0, 50), "arm_left": (-34, 0, -54), "labrys": (20, 0, 0), "pied_right": (0, 0, 3 * g, 0)}, arret),
                         (.5, tourne_(1.4, 6)), (1.0, tourne_(-1.4, -6)), (1.5, tourne_(1, 5)), (2.0, tourne_(-.6, -3)), (2.6, {})])
M.impacts["sonne"] = [2]
M._attaque("cornes", 1.0, [                                                      # coup de cornes de bas en haut
    (0, {}), (.32, {"body@": (0, -3.4 * g, 1.8 * g), "torso": (44, 0, 0), "head": (34, 0, 0), "arm_right": (16, 0, 22), "arm_left": (16, 0, -24)}, arret), (.4, {"body@": (0, -3.6 * g, 2 * g), "torso": (47, 0, 0), "head": (38, 0, 0), "arm_right": (18, 0, 22), "arm_left": (18, 0, -24)}),
    (.52, {"body@": (0, -1 * g, -3.6 * g), "torso": (10, 0, 0), "head": (-34, 0, 12), "arm_right": (30, 0, 30), "arm_left": (30, 0, -32), "pied_left": (0, 0, -4.4 * g, 0), "pied_right": (0, 0, 1.6 * g, 12)}, elan),
    (.64, {"body@": (0, -.8 * g, -3.6 * g), "torso": (4, 0, 0), "head": (-42, 0, 14), "arm_right": (26, 0, 30), "arm_left": (26, 0, -32), "pied_left": (0, 0, -4.4 * g, 0), "pied_right": (0, 0, 1.6 * g, 12)}, arret), (.84, {"body@": (0, -.8 * g, -1.4 * g), "pied_left": (0, .8, -2 * g, 0)}), (1, {})], .5)
M.enregistrer(SORTIE / "minotaure.bbmodel", ecraser=True)
