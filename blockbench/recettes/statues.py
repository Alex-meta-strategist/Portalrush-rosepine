"""Les pétrifiés : cinq habitants de Rosépine changés en pierre pendant qu'ils fuyaient, et la gangue qui enferme un joueur.

    PYTHONPATH=<skill>/scripts python statues.py

Écrit ../decor/*.bbmodel et les modèles d'objets rosepine:decor/... du pack de textures. terrain/placer.py les pose dans le labyrinthe.
"""
import json
from pathlib import Path

import numpy as np

import modele as bb
from commun import dessin, monstre
from fabriquer_monstres import ecrire_json, pieces

ICI = Path(__file__).resolve().parents[2]
TX, DECOR = ICI / "resourcepacks/rosepine-textures/assets/rosepine", ICI / "blockbench/decor"
DECOR.mkdir(parents=True, exist_ok=True)


def corps(id, graine, pose, robe=False, extra=None):
    """Un humain de pierre, taille joueur. pose : {groupe: (x, y, z)}, mêmes sens que les animations."""
    M = monstre(id, graine)
    M.matiere("pierre", [(92, 92, 94), (112, 112, 113), (130, 130, 130), (148, 148, 146), (168, 168, 164)], "roche")
    M.matiere("pierre_etoffe", [(104, 103, 102), (124, 123, 121), (143, 142, 139), (162, 161, 157)], "tissu")
    M.matiere("pierre_creux", [(48, 48, 51), (60, 60, 62), (74, 74, 76)], "uni")
    M.bipede(hanches=12, epaules=22.5, ecart_epaules=6, ecart_jambes=2, coude=17, main=11.5, tete=24, taille=13, flexion=0)
    M.cube("torso", "torse", (-4, 12, -2), (8, 12, 4), "pierre_etoffe", dessus=("mousse", 1) if graine % 2 else None, motifs=dessin(["........", "cccccccc", "........", "........", "...c....", "...c....", "cccccccc"], {"c": ("pierre_creux", 1)}, v=2))
    M.cube("head", "tete", (-4, 24, -4), (8, 8, 8), "pierre", motifs=dessin([".cc..cc.", ".cc..cc.", "........", "...cc...", "..cccc..", "..cccc.."], {"c": ("pierre_creux", 0)}, v=2))
    M.cube("head", "cheveux", (-4, 25, -3.6), (8, 7, 8), "pierre_etoffe", gonfle=.45, dessus=("mousse", 1) if graine == 73 else None)
    M.cube("head", "visage", (-3, 25, -4.3), (6, 5, 1), "pierre", gonfle=-.1, motifs=dessin(["cc..cc", "cc..cc", "..cc..", ".cccc.", ".cccc."], {"c": ("pierre_creux", 0)}))
    M.membre("arm", 4, 4, "pierre_etoffe", haut=1.5, bas=0, longueur=6)
    M.membre("forearm", 4, 4, "pierre", haut=.5, longueur=6, gonfle=-.12)
    M.membre("leg", 4, 4, "pierre", haut=0, longueur=6, gonfle=-.05)
    M.membre("shin", 4, 4, "pierre", haut=.5, longueur=6, gonfle=-.15)
    if robe:
        M.cube("body", "robe", (-4.5, 1, -2.5), (9, 12, 5), "pierre_etoffe", gonfle=.3, franges=2)
    else:
        M.cube("body", "tunique", (-4, 7, -2), (8, 6, 4), "pierre_etoffe", gonfle=.35, franges=2)
    if extra:
        extra(M)
    for n, r in pose.items():
        if n.endswith("@"):
            M.groupes[n[:-1]]["pivot"] += np.array(r, float)
            for g in [n[:-1], *M._descendants(n[:-1])]:
                if g != n[:-1]:
                    M.groupes[g]["pivot"] += np.array(r, float)
                for c in M.groupes[g]["cubes"]:
                    for k in "fto":
                        c[k] = c[k] + np.array(r, float)
        else:
            M.groupes[n]["rot"] = np.array(r, float) * (-1, -1, 1)
    M.pret = True
    return M


def panier(M):
    M.cube("main_left", "panier", (-9.5, 5, -3.5), (7, 5, 7), "pierre_etoffe", gonfle=.1, motifs=dessin(["c.c.c.c", ".c.c.c.", "c.c.c.c"], {"c": ("pierre_creux", 2)}, ["north", "south", "east", "west"]))


def bouclier(M):
    M.cube("forearm_left", "bouclier", (-11, 9.4, -7), (10, 2, 14), "pierre", motifs=dessin(["cccccccccc", "c........c", "c..cccc..c", "c.c....c.c", "c.c.cc.c.c", "c.c.cc.c.c", "c.c....c.c", "c..cccc..c", "c........c", "cccccccccc"], {"c": ("pierre_creux", 1)}, ["down"], v=2))


POSES = {
    "fuit": (dict(torso=(16, 0, 0), head=(-6, 48, 0), arm_right=(-66, 0, 10), forearm_right=(-50, 0, 0), arm_left=(48, 0, -12), forearm_left=(-60, 0, 0), leg_right=(34, 0, 0), shin_right=(30, 0, 0), leg_left=(-42, 0, 0), shin_left=(16, 0, 0)), False, None),
    "se_cache": (dict(torso=(20, 0, 0), head=(24, 0, 0), arm_right=(-116, 0, -28), forearm_right=(-60, 0, 0), arm_left=(-116, 0, 28), forearm_left=(-60, 0, 0), leg_right=(-6, 0, 4), leg_left=(-6, 0, -4), shin_right=(8, 0, 0), shin_left=(8, 0, 0)), True, None),
    "se_retourne": (dict(torso=(-10, 56, 0), head=(-6, 52, 0), arm_right=(-40, 0, 46), forearm_right=(-20, 0, 0), arm_left=(-96, 0, -30), forearm_left=(-10, 0, 0), leg_right=(26, 0, 0), leg_left=(-24, 0, 0), shin_right=(14, 0, 0), shin_left=(8, 0, 0)), True, panier),
    "a_genoux": ({"body@": (0, -5.6, 0), "torso": (14, 0, 0), "head": (-26, 0, 0), "arm_right": (-150, 0, 12), "forearm_right": (-16, 0, 0), "arm_left": (-140, 0, -12), "forearm_left": (-20, 0, 0), "leg_right": (0, 0, 4), "shin_right": (86, 0, 0), "leg_left": (-4, 0, -4), "shin_left": (88, 0, 0)}, False, None),
    "garde": (dict(torso=(8, -20, 0), head=(-4, 16, 0), arm_left=(-80, 0, 10), forearm_left=(-20, 0, 0), arm_right=(20, 0, 24), forearm_right=(-70, 0, 0), leg_right=(24, 0, 4), leg_left=(-28, 0, -4), shin_right=(18, 0, 0), shin_left=(26, 0, 0)), False, bouclier)}


def exporter(nom, M):
    M.anims = {"idle": dict(duree=1, boucle="loop", temps=[0.], V=[{}])}
    chemin = DECOR / f"{nom}.bbmodel"
    M.enregistrer(chemin, ecraser=True)
    d = json.loads(chemin.read_text("utf8"))
    d["animations"] = []
    chemin.write_text(json.dumps(d, ensure_ascii=False), "utf8")
    m = bb.charger(chemin)
    brouillon = Path("/tmp/decor")
    P = pieces(m, brouillon, "rosepine", nom, {})
    assert len(P) == 1 and P[0]["k"] > .999, (nom, [(p["name"], p["k"]) for p in P])
    q = brouillon / f"models/item/monstres/{nom}/{P[0]['name']}.json"
    o = json.loads(q.read_text("utf8"))
    o["textures"] = {"0": f"rosepine:item/decor/{nom}", "particle": f"rosepine:item/decor/{nom}"}
    ecrire_json(TX / f"models/item/decor/{nom}.json", o)
    ecrire_json(TX / f"items/decor/{nom}.json", {"model": {"type": "minecraft:model", "model": f"rosepine:item/decor/{nom}"}})
    (TX / "textures/item/decor").mkdir(parents=True, exist_ok=True)
    m.tex.save(TX / f"textures/item/decor/{nom}.png")
    c = P[0]["c0"] + m.bones[P[0]["name"]]["origin"]
    return [round(-c[0] / 16, 4), round(c[1] / 16, 4), round(-c[2] / 16, 4)]


if __name__ == "__main__":
    centres = {}
    for i, (nom, (pose, robe, extra)) in enumerate(POSES.items()):
        centres["petrifie_" + nom] = exporter("petrifie_" + nom, corps("petrifie_" + nom, 70 + i, pose, robe, extra))
    G = monstre("gangue", 90)                                                    # des plaques de pierre qui se referment sur le joueur
    G.matiere("pierre", [(92, 92, 94), (112, 112, 113), (130, 130, 130), (148, 148, 146), (168, 168, 164)], "roche")
    G.os("root", (0, 0, 0))
    r = np.random.default_rng(4)
    for i in range(8):
        a = 45 * i
        for j, (y, h) in enumerate(((0, 11), (10, 10), (19, 9))):
            q = 8.4 - (j == 2) * 1.6 + r.uniform(-.5, .5)
            if j == 2 and i in (0, 1, 7):                                           # une fente pour voir dehors
                continue
            G.cube("root", f"plaque_{i}_{j}", (-3, y + r.uniform(-1, 1), -q - 1.5), (6, h, 3), "pierre", tourne=(0, a + r.uniform(-9, 9), 0), pivot=(0, y, 0), gonfle=round(.02 * i + .1 * j, 3))
    G.cube("root", "dessus", (-5, 28, -5), (10, 3, 10), "pierre", tourne=(0, 20, 0))
    G.pret = True
    centres["gangue"] = exporter("gangue", G)
    (DECOR / "centres.json").write_text(json.dumps(centres, indent=1) + "\n", "utf8")
    print(centres)
