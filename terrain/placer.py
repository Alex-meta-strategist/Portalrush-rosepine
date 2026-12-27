"""Pose les monstres, les coffres et les pétrifiés de Rosépine : trouve la vraie place libre la plus proche de chaque endroit voulu, remplit ile.json.

    python placer.py        (après fabriquer_ile.py, avant generer_ile.py)

Une place n'est retenue que si l'on peut y aller à pied depuis le départ. Écrit aussi terrain/petrifies.mcfunction, qui pose les statues.
"""
import json
from collections import deque
from pathlib import Path

import numpy as np

import dedale
from fabriquer_ile import BASE, C, DEPART, MERES, RONCIER

ICI = Path(__file__).resolve().parent.parent
MOUS = ("air", "short_grass", "fern", "pink_petals", "rose_bush", "moss_carpet")


def main():
    T = np.load(ICI.parent / "terrain-rosepine.npz")
    V, noms, h, I = T["volume"], [str(n) for n in T["noms"]], T["haut"], json.loads(str(T["infos"]))
    S = ~np.isin(V, [i for i, b in enumerate(noms) if b.split("[")[0] in MOUS])
    N, r = V.shape[1], np.random.default_rng(12)

    def pieds(x, z, y):
        for yy in range(y + 1, y - 4, -1):
            if S[yy - 1, z, x] and not S[yy:yy + 3, z, x].any():
                return yy
    x0, z0 = DEPART[0] + C, DEPART[1] + C
    vu, q = {(x0, z0): int(h[z0, x0]) + 1}, deque([(x0, z0)])
    while q:
        x, z = q.popleft()
        for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            u, w = x + a, z + b
            if (u, w) not in vu and 0 <= u < N and 0 <= w < N and (y := pieds(u, w, vu[x, z])):
                vu[u, w] = y
                q.append((u, w))
    pris = []

    def libre(x, z, r_, haut):
        y = vu.get((x, z))
        return y and all(abs(vu.get((x + a, z + b), 999) - y) <= 1 for a in range(-r_, r_ + 1) for b in range(-r_, r_ + 1)) and not S[y + 1:y + haut, z - r_:z + r_ + 1, x - r_:x + r_ + 1].any()

    def place(x, z, r_=1, haut=4, ecart=3., loin=14, bas=None, obligatoire=True):
        for d2, u, w in sorted((a * a + b * b, int(x + C) + a, int(z + C) + b) for a in range(-loin, loin + 1) for b in range(-loin, loin + 1)):
            if libre(u, w, r_, haut) and (bas is None or vu[u, w] <= bas) and all(np.hypot(u - a, w - b) >= max(ecart, e) for a, b, e in pris):
                return u, vu[u, w], w
        if obligatoire:
            raise SystemExit(f"Pas de place près de {x}, {z}")
    postes, coffres, statues = [], [], []
    vers = lambda x, z, u, w: (round(np.degrees(np.arctan2(-(u - x), w - z)) / 5) * 5 + 180) % 360 - 180

    def poste(m, x, z, regarde, r_=1, haut=4, ecart=3.5, loin=14, bas=None, obligatoire=True):
        p = place(x, z, r_, haut, ecart, loin, bas, obligatoire)
        if p:
            u, y, w = p
            pris.append((u, w, ecart))
            postes.append({"monstre": m, "x": u - C + .5, "y": y, "z": w - C + .5, "yaw": int(vers(u - C, w - C, *regarde))})
        return p
    pol = lambda k, j: (dedale.milieu(k) * np.cos(dedale.angle(k, j)), dedale.milieu(k) * np.sin(dedale.angle(k, j)))
    sol = [tuple(c) for c in I["solution"]]
    dehors = lambda x, z, d=20: ((x * (1 + d / np.hypot(x, z))), z * (1 + d / np.hypot(x, z)))

    # --- le chef, au milieu, tourné vers l'entrée de l'arène (au nord)
    poste("meduse", 0, 0, (0, -20), 2, 6, 6)
    # --- la forêt : des dryades au pied des Arbres-Mères et en petits groupes, des ronces dans les ronciers
    for x, z, _ in MERES:
        for a in (0, 2.1, 4.2):
            poste("dryade", x + 11 * np.cos(a + .5), z + 11 * np.sin(a + .5), dehors(x, z, -25), ecart=5)
    for x, z in ((-34, 146), (48, 148), (86, 118), (-92, 86), (150, -10), (128, 14), (-146, -52), (-118, -96), (20, -146), (92, -118)):
        for a in (0, 1):
            poste("dryade", x + 6 * a, z + 4 * a, DEPART if z > 60 else dehors(x, z, -40), ecart=5, obligatoire=False)
    for x, z, R in RONCIER:
        for i in range({26: 6, 19: 4, 18: 4}[R]):
            a = i * 2.4
            poste("ronce", x + R * .75 * np.sqrt((i + .5) / 6) * np.cos(a), z + R * .75 * np.sqrt((i + .5) / 6) * np.sin(a), dehors(x, z, -25), ecart=5, loin=10, obligatoire=False)
    for x, z in ((14, 134), (-24, 128), (62, 122), (-128, 62), (-134, -20), (132, -34)):
        poste("ronce", x, z, DEPART if z > 60 else dehors(x, z), ecart=5, obligatoire=False)
    # --- le labyrinthe : les ronces dans les haies, puis des minotaures de plus en plus serrés vers le centre
    long = {}
    d = 0.
    for a, b in zip(sol[:-1], sol[1:]):
        d += dedale.longueur(a, b)
        long[b] = d
    total = d
    for i, k in enumerate(np.linspace(24, total * .62, 9)):
        c = min(long, key=lambda c: abs(long[c] - k))
        x, z = pol(*c)
        a = np.arctan2(z, x)
        poste("ronce", x + 1.9 * np.cos(a) * (-1) ** i, z + 1.9 * np.sin(a) * (-1) ** i, dehors(x, z), 0, 4, 4, 8, BASE + 1)
    for c in I["bouts"]:                                                       # au fond des culs-de-sac, il y a toujours quelqu'un
        x, z = pol(*c)
        poste("ronce" if c[0] >= 6 and r.random() < .6 else "minotaure", x, z, dehors(x, z), 1, 4, 5, 8, BASE + 1)
    for k in np.linspace(total * .16, total * .97, 9):
        c = min(long, key=lambda c: abs(long[c] - k))
        poste("minotaure", *pol(*c), pol(*sol[max(0, sol.index(c) - 1)]), 1, 4, 5, 9, BASE + 1)
    for nom, x, z, a in I["cours"]:
        for s in (-1, 1):
            poste("minotaure" if nom != "rosier" else "ronce", x - 9 * s * np.sin(a), z + 9 * s * np.cos(a), (x, z) if nom == "taureau" else dehors(x, z), 1, 4, 5, 9, BASE + 1)
        if nom == "rosier":
            poste("minotaure", x + 5 * np.cos(a), z + 5 * np.sin(a), dehors(x, z), 1, 4, 5, 10, BASE + 1)

    # --- les coffres : adossés à quelque chose, ouverts vers l'air libre
    def coffre(contenu, x, z, loin=14, bas=None):
        choix = []
        for a in range(-loin, loin + 1):
            for b in range(-loin, loin + 1):
                u, w = int(x + C) + a, int(z + C) + b
                y = vu.get((u, w))
                if not y or (bas and y > bas) or V[y, w, u] and S[y, w, u] or any(np.hypot(u - i, w - j) < 2.5 for i, j, _ in pris):
                    continue
                for sens, dx, dz in (("east", 1, 0), ("west", -1, 0), ("south", 0, 1), ("north", 0, -1)):
                    if S[y:y + 2, w - dz, u - dx].all() and vu.get((u + dx, w + dz)) == y and vu.get((u + 2 * dx, w + 2 * dz)):
                        choix.append((a * a + b * b, u, y, w, sens))
        if not choix:
            raise SystemExit(f"Pas de mur pour un coffre près de {x}, {z}")
        _, u, y, w, sens = min(choix)
        pris.append((u, w, 0))
        coffres.append({"x": u - C, "y": y, "z": w - C, "sens": sens, "contenu": contenu})
    for x, z, _ in MERES:
        coffre("arbre_mere", x, z + 2)
    for x, z, R in RONCIER:
        coffre("roncier", x, z)
    for i, c in enumerate(I["bouts"]):
        coffre("haie" if c[0] >= 6 else "pierre", *pol(*c), 7, BASE + 1)
    for nom, x, z, a in I["cours"]:
        coffre("cour_" + nom if nom == "visage" else "cour", x, z, 12, BASE + 1)
    for a, c in ((.9, "meduse"), (2.24, "meduse_arc")):                        # le trésor, au sud de l'arène, derrière elle
        coffre(c, 26 * np.cos(a), 26 * np.sin(a), 10, BASE + 1)

    # --- les pétrifiés : ils tournent le dos au centre. Marcher à l'inverse de leur fuite mène à Méduse
    formes, centres = ["fuit", "se_retourne", "fuit", "garde", "se_cache", "fuit", "a_genoux"], json.loads((ICI / "blockbench/decor/centres.json").read_text("utf8"))

    def statue(x, z, regarde, forme, loin=5, haut=BASE + 1, ecart=2.5):
        p = place(x, z, 0, 3, ecart, loin, haut, False)
        if p:
            u, y, w = p
            pris.append((u, w, 1.5))
            statues.append(("petrifie_" + forme, u - C + .5, y, w - C + .5, int(vers(u - C, w - C, *regarde))))
    n = 0
    for i in range(1, len(sol) - 1):
        k = long[sol[i]]
        if i % 2 == 0 or sol[i + 1][0] != sol[i][0] and i % 3 == 0:           # aux tournants surtout
            (x, z), a = pol(*sol[i]), dedale.angle(*sol[i])
            statue(x + 2 * np.cos(a) * (-1) ** i, z + 2 * np.sin(a) * (-1) ** i, pol(*sol[i - 1]), formes[n % 7])
            n += 1
    for a, q_, f in ((-1.2, 24, "a_genoux"), (-1.95, 23, "se_cache"), (-1.45, 16, "garde"), (.2, 24.5, "se_cache"), (2.9, 24, "a_genoux"), (-.4, 15, "garde"), (-2.7, 15.5, "fuit"), (1.6, 24, "se_retourne")):
        statue(q_ * np.cos(a), q_ * np.sin(a), (40 * np.cos(a), 40 * np.sin(a)) if f in ("fuit", "se_cache") else (0, 0), f, 4)
    for x, z, f in ((5, 121, "fuit"), (-6, 125, "se_retourne"), (9, 128, "fuit")):    # trois ont passé la porte
        statue(x, z, (DEPART[0], DEPART[1] + 20), f, 5, 120)
    lieux = [f"{int(np.floor(x))} {int(np.floor(z))}" for _, x, _, z, _ in statues]
    L = ["# Pose les pétrifiés. Appelée au montage de l'île, fabriquée par terrain/placer.py.", *[f"forceload add {p}" for p in lieux],
         *[f"execute unless loaded {int(np.floor(x))} {y} {int(np.floor(z))} run return run schedule function rosepine:terrain/petrifies 10t replace" for _, x, y, z, _ in statues], "kill @e[type=minecraft:item_display,tag=rosepine.petrifie]"]
    for f, x, y, z, yaw in statues:
        t = centres[f]
        L.append(f'summon minecraft:item_display {x} {y} {z} {{Tags:["rosepine.petrifie"],Rotation:[{yaw}f,0f],view_range:1.5f,item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"rosepine:decor/{f}"}}}},transformation:{{translation:[{t[0]}f,{t[1]}f,{t[2]}f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}}}')
        L.append(f"fill {int(np.floor(x))} {y} {int(np.floor(z))} {int(np.floor(x))} {y + 1} {int(np.floor(z))} minecraft:barrier")
    L += [*[f"forceload remove {p}" for p in lieux], "function rosepine:terrain/termine"]
    F = ICI / "datapacks/rosepine-terrain/data/rosepine/function/terrain"
    (F / "petrifies.mcfunction").write_text("\n".join(L) + "\n", "utf8", newline="\n")
    p = F / "installer.mcfunction"
    p.write_text(p.read_text("utf8").replace("function rosepine:terrain/termine", "function rosepine:terrain/petrifies"), "utf8", newline="\n")

    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    fiche["chef"] = {"monstre": "meduse", "nom": "Méduse", "reveil": "Ne croise pas son regard", "victoire": "Méduse ferme enfin les yeux", "zone": {"x": .5, "y": BASE + 1, "z": .5, "rayon": 27}}
    fiche["postes"], fiche["coffres"] = postes, coffres
    fiche["tentes"] = [{"nom": n, "x": int(x), "y": BASE + 1, "z": int(z), "rayon": 12} for n, (_, x, z, _) in zip(("La cour du Taureau", "La cour du Rosier", "La cour de la Main", "La cour du Visage"), I["cours"])] + [{"nom": "L'arène de Méduse", "x": 0, "y": BASE + 1, "z": 0, "rayon": 29}]
    t = json.dumps({k: v for k, v in fiche.items() if k not in ("tentes", "postes", "coffres")}, ensure_ascii=False, indent=2)[:-2]
    ligne = lambda k: f'  "{k}": [\n' + ",\n".join("    " + json.dumps(e, ensure_ascii=False) for e in fiche[k]) + "\n  ]"
    (ICI / "ile.json").write_text(t + ",\n" + ",\n".join(ligne(k) for k in ("tentes", "postes", "coffres")) + "\n}\n", "utf8")
    compte = {}
    for p in postes:
        compte[p["monstre"]] = compte.get(p["monstre"], 0) + 1
    print(compte, len(postes), "monstres,", len(coffres), "coffres,", len(statues), "pétrifiés ; on marche sur", round(100 * len(vu) / T["terre"].sum()), "% de l'île")
    # le bon chemin est-il vraiment ouvert, de la porte à l'arène ?
    bouche = [c for c in sol if not any((int(pol(*c)[0] + C) + a, int(pol(*c)[1] + C) + b) in vu and vu[int(pol(*c)[0] + C) + a, int(pol(*c)[1] + C) + b] == BASE + 1 for a in range(-2, 3) for b in range(-2, 3))]
    print("cases bouchées sur le bon chemin :", bouche, "; arène atteinte :", vu.get((C + 12, C)) is not None)
    dans = {c for c in vu if np.hypot(c[0] - C, c[1] - C) < dedale.MUR[-1] - 2 and vu[c] == BASE + 1}
    # marche réelle, au bloc près, sans grimper : c'est elle qui dit si un trou dans un mur raccourcit tout
    D, q = {}, deque()
    for c in dans:
        if abs(c[0] - C) < 3 and c[1] - C > dedale.MUR[-1] - 5:
            D[c] = 0
            q.append(c)
    while q:
        c = q.popleft()
        for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            e = (c[0] + a, c[1] + b)
            if e in dans and e not in D:
                D[e] = D[c] + 1
                q.append(e)
    print("de la porte à Méduse, à pied :", D.get((C + 12, C)), "blocs ;", round(100 * len(D) / len(dans)), "% du labyrinthe accessible par la porte")


if __name__ == "__main__":
    main()
