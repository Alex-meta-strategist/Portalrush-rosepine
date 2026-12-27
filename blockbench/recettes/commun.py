"""Ce que les monstres de Rosépine ont en commun : écorce pâle, feuilles d'azalée, ronces, écailles, bronze verdi, et une lueur rose dans les yeux.

Lance une recette avec les scripts du skill portalrush-ile dans PYTHONPATH :
    PYTHONPATH=<skill>/scripts python dryade.py ../monstres
"""
import math
import sys
from pathlib import Path

from dessiner_monstres import Monstre, arret, dessin, doux, droit, elan  # noqa: F401

SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "monstres")
sin = lambda x: math.sin(2 * math.pi * x)


def monstre(id, graine):
    M = Monstre(id, graine=graine)
    M.matiere("bois_pale", [(126, 112, 84), (152, 138, 104), (176, 162, 126), (198, 186, 150), (216, 206, 174)], "ecorce")
    M.matiere("bois_sombre", [(44, 32, 24), (62, 46, 33), (82, 62, 44), (104, 81, 58)], "ecorce")
    M.matiere("feuille", [(62, 82, 24), (88, 110, 32), (114, 138, 42), (142, 166, 56), (170, 192, 78)], "mousse")
    M.matiere("feuille_sombre", [(32, 54, 24), (46, 72, 30), (62, 92, 38), (82, 114, 48)], "mousse")
    M.matiere("petale", [(150, 34, 52), (184, 48, 68), (212, 70, 92), (232, 104, 124)], "peau")
    M.matiere("petale_clair", [(212, 108, 138), (232, 142, 166), (244, 176, 194), (252, 208, 220)], "peau")
    M.matiere("ronce", [(42, 26, 24), (58, 36, 30), (76, 48, 38), (94, 62, 46)], "ecorce")
    M.matiere("epine", [(112, 46, 38), (146, 64, 50), (180, 90, 68), (212, 128, 98)], "os")
    M.matiere("terre", [(50, 36, 26), (66, 48, 34), (84, 62, 44), (102, 76, 54)], "roche")
    M.matiere("rose", [(214, 62, 122), (242, 112, 160), (255, 170, 200), (255, 226, 238)], "lueur")
    M.matiere("pelage", [(58, 36, 28), (80, 51, 38), (103, 68, 49), (127, 87, 63), (152, 109, 80)], "poil")
    M.matiere("criniere", [(24, 17, 18), (37, 27, 27), (52, 39, 37), (70, 53, 49)], "poil")
    M.matiere("mufle", [(110, 78, 66), (138, 100, 84), (164, 122, 102), (186, 146, 124)], "peau")
    M.matiere("sabot", [(24, 22, 24), (36, 33, 35), (50, 46, 47), (66, 61, 60)], "os")
    M.matiere("ivoire", [(150, 134, 104), (184, 168, 134), (212, 198, 166), (232, 222, 196), (246, 240, 222)], "os")
    M.matiere("bronze", [(92, 58, 28), (128, 84, 40), (164, 112, 56), (200, 148, 80), (230, 186, 116)], "cuir")
    M.matiere("verdigris", [(38, 92, 80), (54, 120, 102), (76, 148, 124), (106, 176, 148), (148, 204, 176)], "cuir")
    M.matiere("pourpre", [(74, 16, 26), (100, 24, 34), (128, 36, 44), (154, 52, 58)], "tissu")
    M.matiere("lin_blanc", [(166, 158, 146), (192, 186, 174), (214, 210, 200), (234, 231, 224), (248, 246, 242)], "tissu")
    M.matiere("ecaille", [(24, 62, 48), (34, 84, 62), (48, 108, 78), (68, 134, 96), (98, 162, 118)], "cuir")
    M.matiere("ventre", [(150, 164, 104), (174, 188, 124), (198, 208, 148), (218, 226, 176)], "cuir")
    M.matiere("peau_gorgone", [(112, 146, 112), (134, 168, 130), (156, 188, 148), (178, 206, 168)], "peau")
    M.matiere("dore", [(150, 96, 22), (204, 142, 40), (246, 196, 72), (255, 232, 140)], "cuir")
    M.matiere("nuit", [(12, 10, 14), (22, 18, 24), (34, 28, 36)], "uni")
    M.cachees, M.en_plus = [], []                    # groupes invisibles sauf mention contraire ; fonctions (nom, u) -> bouts de pose
    depart = M.animation

    def animation(nom, duree, f, boucle=False, tenir=False):
        def g(t):
            u, q = t / duree, dict(f(t))
            for h in M.en_plus:
                for k, v in h(nom, u, t).items():
                    if k in q and not k.endswith("*"):
                        q[k] = tuple(a + b for a, b in zip(q[k], v))
                    elif k in M.garde and not k.endswith("*"):
                        q[k] = tuple(a + b for a, b in zip(M.garde[k], v))
                    else:
                        q.setdefault(k, v)
            for n in M.cachees:
                q.setdefault(n + "*", 0)
            return q
        depart(nom, duree, g, boucle, tenir)
    M.animation = animation
    return M


def cache(M, nom, pivot, parent):
    """Un groupe qu'on ne voit pas sur le monstre : un projectile, un piège. Le jeu en tire un modèle à part."""
    M.os(nom, pivot, parent)
    M.cachees.append(nom)


def fleur(M, groupe, nom, c, t=3, sens="up", tourne=(0, 0, 0)):
    """Une petite rose : trois carrés de pétales de plus en plus clairs."""
    x, y, z = c
    M.cube(groupe, nom + "_1", (x - t / 2, y, z - t / 2), (t, 1, t), "petale", tourne=tourne, pivot=c, gonfle=.2)
    M.cube(groupe, nom + "_2", (x - max(1, t - 1) / 2, y + .7, z - max(1, t - 1) / 2), (max(1, t - 1), 1, max(1, t - 1)), "petale_clair", tourne=(tourne[0], tourne[1] + 45, tourne[2]), pivot=c)
