"""Fabrique le terrain de Rosépine : la forêt de cyprès, et l'immense labyrinthe rond avec l'arène de Méduse au centre.

    python fabriquer_ile.py [--graine 7] [--sans-monde]

Écrit ../monde (jamais par-dessus un monde existant), ../images/plan.png et terrain-rosepine.npz à côté du dépôt.
La forêt reprend les mesures du monde du créateur : cyprès en feuilles d'azalée de 11 à 19 blocs, un tous les 10 blocs environ,
sol à moitié d'herbe, un quart de mousse, un quart de pavés. Le tracé du labyrinthe est dans dedale.py.
"""
import argparse
import json
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage as ni

import dedale
from dedale import ANNEAUX, CASES, COEUR, MUR, PAS, angle, milieu
from monde import ecrire_monde

ICI = Path(__file__).resolve().parent.parent
N, NY, BASE, C = 384, 200, 100, 192                          # largeur, hauteur du volume, niveau du labyrinthe, centre
BORD = MUR[-1]
DEPART = (6, 170)                                            # une butte au sud, d'où l'on voit par-dessus les murs
FEUILLES = "azalea_leaves[distance=7,persistent=true,waterlogged=false]"
FLEURIES = "flowering_azalea_leaves[distance=7,persistent=true,waterlogged=false]"
CHENE = "oak_leaves[distance=7,persistent=true,waterlogged=false]"
CERISIER = "cherry_leaves[distance=7,persistent=true,waterlogged=false]"
DESSOUS = ["smooth_basalt", "cobbled_deepslate", "deepslate", "tuff", "stone", "andesite"]
LAMPE = "pearlescent_froglight"
MERES = [(-140, 20, 38), (128, -76, 34), (-62, -150, 33)]    # les trois Arbres-Mères : x, z, hauteur
RONCIER = [(140, 62, 26), (-118, 108, 19), (40, -152, 18)]   # les ronciers de la forêt : x, z, rayon
FERME = 122                                                  # en deçà, le sol est plat
COULEURS = {"air": (120, 170, 220), "grass_block": (104, 142, 62), "moss_block": (88, 110, 44), "dirt": (134, 96, 67), "mossy_cobblestone": (110, 121, 94), "cobblestone": (127, 127, 127), "stone": (125, 125, 125), "andesite": (136, 136, 137),
            "tuff": (108, 109, 102), "deepslate": (80, 80, 82), "cobbled_deepslate": (77, 77, 80), "smooth_basalt": (72, 72, 78), "podzol": (92, 63, 24), "rooted_dirt": (144, 103, 76), "coarse_dirt": (119, 85, 59), "azalea_leaves": (128, 150, 52),
            "flowering_azalea_leaves": (150, 130, 90), "oak_leaves": (72, 110, 40), "cherry_leaves": (229, 172, 194), "calcite": (223, 224, 220), "diorite": (188, 188, 189), "polished_diorite": (200, 200, 202), "smooth_quartz": (236, 230, 223),
            "quartz_block": (236, 230, 223), "quartz_bricks": (234, 229, 221), "quartz_pillar": (235, 230, 224), "chiseled_quartz_block": (231, 226, 218), "stone_bricks": (122, 121, 122), "cracked_stone_bricks": (118, 117, 118), "mossy_stone_bricks": (115, 121, 105),
            "chiseled_stone_bricks": (119, 118, 119), "polished_andesite": (132, 135, 134), "pink_terracotta": (161, 78, 78), "red_nether_bricks": (70, 7, 9), "dark_oak_wood": (60, 46, 26), "mangrove_wood": (84, 56, 47), "spruce_wood": (58, 37, 16),
            "stripped_mangrove_wood": (119, 54, 47), "red_wool": (160, 39, 34), "pink_wool": (237, 141, 172), "magenta_wool": (189, 68, 179), "oak_wood": (109, 85, 50), "snow_block": (249, 254, 254), LAMPE: (246, 226, 238),
            "weathered_copper": (108, 153, 110), "oxidized_copper": (82, 162, 132), "waxed_weathered_copper": (108, 153, 110), "waxed_oxidized_copper": (82, 162, 132), "waxed_oxidized_cut_copper": (79, 153, 126), "gold_block": (246, 208, 61),
            "polished_blackstone": (53, 48, 56), "deepslate_tiles": (54, 54, 55), "short_grass": (112, 150, 66), "fern": (104, 140, 60), "pink_petals": (230, 170, 195), "rose_bush": (140, 70, 50), "moss_carpet": (88, 110, 44), "bone_block": (229, 225, 207)}


def bruit(forme, echelle, graine, octaves=3):
    r, out, a, t = np.random.default_rng(graine), np.zeros(forme), 1., 0.
    for o in range(octaves):
        e = echelle / 2 ** o
        g = r.standard_normal([int(np.ceil(n / e)) + 4 for n in forme])
        out += a * ni.map_coordinates(g, np.meshgrid(*[np.arange(n) / e + 1 for n in forme], indexing="ij"), order=3, mode="nearest")
        t += a * a
        a *= .5
    return out / np.sqrt(t) / .62


def bruit3(forme, echelle, graine, octaves=2):
    """Le même en volume, calculé quatre fois moins fin puis agrandi : personne ne voit la différence sous terre."""
    p = bruit([n // 4 + 2 for n in forme], echelle / 4, graine, octaves)
    return ni.zoom(p, 4, order=1)[:forme[0], :forme[1], :forme[2]]


pas = lambda x: np.clip(x, 0, 1) ** 2 * (3 - 2 * np.clip(x, 0, 1))


def contour(g):
    P = int(N * 1.26)
    c = np.arange(P) - P / 2 + .5
    Z, X = np.meshgrid(c, c, indexing="ij")
    n1, n2 = bruit((P, P), N * .3, g + 1, 1), bruit((P, P), N * .11, g + 2, 2)
    ax = az = N * .49
    ox = oz = 0.
    ferme = sum(.16 * np.exp(-(np.hypot(X - x, Z - z) / 26) ** 2) for x, z in [DEPART] + [q[:2] for q in MERES + RONCIER])      # la terre ne manque jamais sous un lieu
    for _ in range(60):
        m = 1 - (np.abs((X - ox) / ax) ** 2.6 + np.abs((Z - oz) / az) ** 2.6) ** (1 / 2.6) + .04 * n1 + .026 * n2 + ferme > 0
        for flou in (0, 5):
            m = ni.gaussian_filter(m.astype(float), flou) > .5 if flou else m
            l, _ = ni.label(m)
            m = l == l[P // 2, P // 2]
        m = ni.binary_fill_holes(m)
        z, x = np.where(m)
        lx, lz = np.ptp(x) + 1, np.ptp(z) + 1
        mx, mz = (x.min() + x.max() + 1) / 2 - P / 2, (z.min() + z.max() + 1) / 2 - P / 2
        if abs(lx - N) <= 2 and abs(lz - N) <= 2 and abs(mx) < 1.5 and abs(mz) < 1.5:
            break
        ax, az, ox, oz = ax * (1 + (N / lx - 1) * .35), az * (1 + (N / lz - 1) * .35), ox - mx * .35, oz - mz * .35
    m = m[z.min():z.max() + 1, x.min():x.max() + 1]
    return m[(np.arange(N) * lz // N)[:, None], (np.arange(N) * lx // N)[None]]


# ============================================================ le relief
def relief(g):
    m = contour(g)
    d = ni.distance_transform_edt(np.pad(m, 1))[1:-1, 1:-1]
    Z, X = np.meshgrid(np.arange(N) - C, np.arange(N) - C, indexing="ij")
    R = np.hypot(X, Z)
    loin = pas((R - FERME) / 26)                                               # 0 au labyrinthe, 1 dans la forêt
    h = BASE + loin * (4.5 + 4.2 * bruit((N, N), 62, g + 3) + 1.3 * bruit((N, N), 24, g + 4, 2))
    h += 11 * np.exp(-(np.hypot(X - DEPART[0], Z - DEPART[1]) / 17) ** 2) * loin
    for x, z, q in [(x, z, 11) for x, z, _ in MERES] + [(*DEPART, 9)] + [(x, z, q * .6) for x, z, q in RONCIER]:          # sols à plat
        e = np.hypot(X - x, Z - z)
        niveau = np.median(h[(e < q) & m])
        h += (niveau - h) * pas((q + 10 - e) / 10)
    h -= 7 * np.clip((12 + 4 * bruit((N, N), 25, g + 5, 2) - d) / 12, 0, 1.12) ** 2
    haut = np.where(m, ni.median_filter(np.round(h).astype(int), 5), 0)
    haut[(R <= BORD + 4) & m] = BASE
    ep = 4 + (17 * (1 - np.exp(-d / 5)) + 60 * (1 - np.exp(-np.clip(d - 8, 0, None) / 50))) * (1 + np.clip(.17 * bruit((N, N), 46, g + 6), -.3, .3)) + 9 * (1 - np.abs(bruit((N, N), 30, g + 7, 2))) * np.clip(d / 25, 0, 1)
    bas = np.maximum(np.round(np.minimum(haut, BASE + 6) - np.clip(ni.gaussian_filter(ep, 1.2), 3, None)).astype(int), 6)
    return m, d, haut, bas, X, Z, R


def sentiers(X, Z, R):
    """Distance au chemin le plus proche : du départ à la porte, le chemin de ronde, et un sentier vers chaque lieu de la forêt."""
    L = [[DEPART, (-4, 152), (3, 136), (0, 116)]]
    A = np.linspace(0, 2 * np.pi, 90)
    L.append([((128 + 5 * np.sin(5 * a)) * np.cos(a), (128 + 5 * np.sin(5 * a)) * np.sin(a)) for a in A])
    for x, z, *_ in MERES + RONCIER:
        q, a = np.hypot(x, z), np.arctan2(z, x)
        L.append([(128 * np.cos(a), 128 * np.sin(a)), ((128 + q) / 2 * np.cos(a + .05), (128 + q) / 2 * np.sin(a + .05)), (x, z)])
    D = np.full(X.shape, 999.)
    for P in L:
        for (a, b), (c, e) in zip(P[:-1], P[1:]):
            t = np.clip(((X - a) * (c - a) + (Z - b) * (e - b)) / ((c - a) ** 2 + (e - b) ** 2 + 1e-9), 0, 1)
            D = np.minimum(D, np.hypot(X - a - t * (c - a), Z - b - t * (e - b)))
    return np.where(R > BORD + 3, D, 999.)


class Chantier:
    def __init__(self, V, noms, haut, graine):
        self.V, self.noms, self.haut, self.r = V, noms, haut, np.random.default_rng(graine)
        self.G = np.random.default_rng(graine + 1).standard_normal((40, 64, 64))
        self.pris = np.zeros(V.shape, bool)                                    # bâti par l'homme : la forêt n'y pousse pas

    def b(self, nom):
        if nom not in self.noms:
            self.noms.append(nom)
        return self.noms.index(nom)

    def bruit(self, y, z, x, e):
        return ni.map_coordinates(self.G, [np.mod(np.asarray(q) / e, s - 1) for q, s in zip((y, z, x), self.G.shape)], order=1, mode="wrap") / .6

    def melange(self, y, z, x, blocs, e=3.2, flou=.35):
        """Un bloc par position, tiré par paquets dans la liste (du plus au moins fréquent au milieu)."""
        q = self.bruit(y, z, x, e) + self.r.normal(0, flou, np.shape(y))
        rang = np.clip(((q + 1.8) / 3.6 * len(blocs)).astype(int), 0, len(blocs) - 1)
        return np.array([self.b(k) for k in blocs])[rang]

    def zone(self, x0, x1, y0, y1, z0, z1):
        x0, y0, z0 = max(0, int(x0)), max(0, int(y0)), max(0, int(z0))
        x1, y1, z1 = min(N, int(x1) + 1), min(NY, int(y1) + 1), min(N, int(z1) + 1)
        S = (slice(y0, y1), slice(z0, z1), slice(x0, x1))
        return S, *np.meshgrid(np.arange(y0, y1), np.arange(z0, z1), np.arange(x0, x1), indexing="ij")

    def remplir(self, S, dedans, blocs, y, z, x, e=3.2, vide_seul=False, bati=True):
        if vide_seul:
            dedans = dedans & (self.V[S] == 0)
        self.V[S][dedans] = self.melange(y[dedans], z[dedans], x[dedans], blocs, e) if isinstance(blocs, list) else self.b(blocs)
        if bati:
            self.pris[S] |= dedans

    def boite(self, cx, cy, cz, a, b, c, blocs, lacet=0., tangage=0., roulis=0., **k):
        """Boîte tournée ; a, b, c = demi-tailles."""
        t, p, r = np.radians([lacet, tangage, roulis])
        Y = np.array([[np.cos(t), 0, np.sin(t)], [0, 1, 0], [-np.sin(t), 0, np.cos(t)]])
        P = np.array([[1, 0, 0], [0, np.cos(p), -np.sin(p)], [0, np.sin(p), np.cos(p)]])
        Q = np.array([[np.cos(r), -np.sin(r), 0], [np.sin(r), np.cos(r), 0], [0, 0, 1]])
        M = Y @ P @ Q
        e = np.abs(M) @ np.array([a, b, c]) + 1
        S, y, z, x = self.zone(cx - e[0], cx + e[0], cy - e[1], cy + e[1], cz - e[2], cz + e[2])
        q = np.stack([x - cx, y - cy, z - cz], -1) @ M
        self.remplir(S, (np.abs(q[..., 0]) <= a) & (np.abs(q[..., 1]) <= b) & (np.abs(q[..., 2]) <= c), blocs, y, z, x, **k)

    def boule(self, cx, cy, cz, a, b, c, blocs, bosse=0., **k):
        S, y, z, x = self.zone(cx - a - 1, cx + a + 1, cy - b - 1, cy + b + 1, cz - c - 1, cz + c + 1)
        q = ((x - cx) / a) ** 2 + ((y - cy) / b) ** 2 + ((z - cz) / c) ** 2
        self.remplir(S, q < 1 + bosse * self.bruit(y, z, x, 2.6), blocs, y, z, x, **k)

    def tube(self, P, rayon, blocs, **k):
        """P : points [(x, y, z)] ; rayon : fonction de 0 à 1, ou nombre. Relie les points par une courbe douce."""
        P = np.array(P, float)
        t = np.linspace(0, len(P) - 1, max(8, int(np.linalg.norm(np.diff(P, axis=0), axis=1).sum() * 1.6)))
        i = np.clip(t.astype(int), 0, len(P) - 2)
        u = (t - i)[:, None]
        p0, p1, p2, p3 = P[np.maximum(i - 1, 0)], P[i], P[i + 1], P[np.minimum(i + 2, len(P) - 1)]
        Q = .5 * (2 * p1 + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u ** 2 + (3 * p1 - p0 - 3 * p2 + p3) * u ** 3)
        r = np.array([rayon(v) if callable(rayon) else rayon for v in t / (len(P) - 1)])
        for (x, y, z), q in zip(Q, r):
            S, yy, zz, xx = self.zone(x - q, x + q + .5, y - q, y + q + .5, z - q, z + q + .5)
            self.remplir(S, (xx - x) ** 2 + (yy - y) ** 2 + (zz - z) ** 2 <= max(q, .87) ** 2, blocs, yy, zz, xx, **k)
        return Q


# ============================================================ la forêt
def peindre(ch, m, d, haut, bas, X, Z, R, chemin, g):
    V, r = ch.V, ch.r
    Y = np.arange(NY)[:, None, None]
    plein = (Y <= haut) & (Y >= bas) & m
    q = np.clip(((bruit3((NY, N, N), 34, g + 8) + (Y - 70) * .012 + 1.5) / 3 * len(DESSOUS) + r.uniform(-.28, .28, V.shape)).astype(np.int16), 0, len(DESSOUS) - 1)
    V[plein] = np.array([ch.b(b) for b in DESSOUS], np.uint16)[q][plein]
    V[plein & (haut - Y <= 3)] = ch.b("dirt")
    veines = np.minimum(np.abs(bruit((N, N), 31, g + 9, 1)), 1.35 * np.abs(bruit((N, N), 25, g + 10, 1)))
    gy, gx = np.gradient(ni.gaussian_filter(haut.astype(float), 2))
    veines *= np.clip(1.5 - np.hypot(gx, gy) * 1.1, .4, 1.5)
    usure = np.clip((chemin - 2 - bruit((N, N), 14, g + 11, 2)) / 5, 0, 1)
    veines = np.minimum(veines, .02 + usure * .9) + r.normal(0, .022, (N, N))
    foret = R > BORD + 3
    s1, s2, s3 = np.quantile(veines[m & foret], [.14, .25, .76])                # les proportions du monde du créateur
    sol = np.array([ch.b(b) for b in ("cobblestone", "mossy_cobblestone", "grass_block", "moss_block")])[np.digitize(veines, [s1, s2, s3])]
    marche = haut > ni.minimum_filter(np.where(m, haut, 999), footprint=np.array([[0, 1, 0], [1, 1, 1], [0, 1, 0]]))
    sol = np.where(marche & (sol == ch.b("grass_block")) & (bruit((N, N), 9, g + 12, 2) > -.35), ch.b("moss_block"), sol)
    for x, z, q_ in RONCIER:                                                   # sous les ronces, rien d'autre ne pousse
        e = np.hypot(X - x, Z - z) + 3 * bruit((N, N), 9, g + 13, 2)
        t = np.where(r.random((N, N)) < .45, ch.b("podzol"), np.where(r.random((N, N)) < .5, ch.b("rooted_dirt"), ch.b("coarse_dirt")))
        sol = np.where(e < q_, t, sol)
    zi, xi = np.indices((N, N))
    V[haut, zi, xi] = np.where(m, sol, 0)


def rochers(ch, d, chemin, R, n=(3, 6, 11, 16)):
    V, r, haut, poses = ch.V, ch.r, ch.haut, []
    for q in [6.5] * n[0] + [4.8] * n[1] + [3.4] * n[2] + [2.2] * n[3]:
        for _ in range(600):
            x, z = r.uniform(8, N - 8, 2)
            i, j = int(z), int(x)
            if d[i, j] < q + 5 or chemin[i, j] < q + 5 or R[i, j] < 140 or any(np.hypot(x - a, z - b) < q + c + 9 for a, b, c in poses) or any(np.hypot(x - C - a, z - C - b) < q + c for a, b, c in [(*DEPART, 14)] + [(a, b, 17) for a, b, _ in MERES] + RONCIER):
                continue
            poses.append((x, z, q))
            break
    for x, z, q in poses:
        H, e, xi, zi = q * r.uniform(.95, 1.35), int(q * 1.7) + 2, int(x), int(z)
        s = haut[zi - 2:zi + 3, xi - 2:xi + 3].min()
        S, yy, zz, xx = ch.zone(xi - e, xi + e, s - 3, s + H * 1.4 + 2, zi - e, zi + e)
        py = yy - (s + H * .3)
        pen, t = r.uniform(-.45, .45, 2), r.uniform(0, np.pi)
        px, pz = xx + .5 - x - pen[0] * py, zz + .5 - z - pen[1] * py
        qx, qz = px * np.cos(t) + pz * np.sin(t), -px * np.sin(t) + pz * np.cos(t)
        dans = np.abs(qx / (q * 1.12)) ** 3.6 + np.abs(qz / (q * 1.12 * r.uniform(.78, 1))) ** 3.6 + np.abs(py / (H * .82)) ** 3.6 < 1
        for _ in range(6):
            v = r.normal(size=3)
            v[1] = abs(v[1]) * .55
            v /= np.linalg.norm(v)
            dans &= qx / q * v[0] + qz / q * v[2] + py / (H * .75) * v[1] < r.uniform(.72, 1)
        ch.remplir(S, dans & ((V[S] == 0) | (yy >= haut[S[1], S[2]][None] - 1)), ["mossy_cobblestone", "stone", "stone", "andesite", "stone"], yy, zz, xx)


def cypres(ch, x, z, H, rayon):
    """Un fuseau de feuilles, plus large au tiers de sa hauteur, avec deux ou trois pousses qui dépassent."""
    r, y0 = ch.r, int(ch.haut[z, x]) + 1
    tronc = 2 + (H > 14)
    pointes = [(0., 0., H)] + [(r.uniform(-1.4, 1.4), r.uniform(-1.4, 1.4), H * r.uniform(.55, .85)) for _ in range(r.integers(1, 4))]
    S, y, zz, xx = ch.zone(x - 5, x + 5, y0 + tronc, y0 + H, z - 5, z + 5)
    dedans = np.zeros(y.shape, bool)
    for dx, dz, h in pointes:
        t = (y - y0 - tronc) / max(h - tronc, 1)
        q = rayon * (.75 if dx else 1) * np.where(t < .28, .55 + .45 * np.clip(t, 0, 1) / .28, np.clip(1 - (t - .28) / .74, 0, 1) ** .8)
        dedans |= (np.hypot(xx - x - dx, zz - z - dz) <= q + .28 * ch.bruit(y, zz, xx, 1.7)) & (t <= 1) & (q > .1)
    dedans &= (ch.V[S] == 0)
    ch.V[S][dedans] = ch.b(FEUILLES)
    t = slice(y0, y0 + max(tronc + 1, int(H * .55)))
    c = ch.V[t, z, x]
    c[:] = ch.b("oak_wood")
    if ch.V[y0 - 1, z, x]:
        ch.V[y0 - 1, z, x] = ch.b("dirt")
    for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):                            # racines
        if r.random() < .5 and ch.V[y0, z + b, x + a] == 0 and ch.haut[z + b, x + a] >= y0 - 1:
            ch.V[y0, z + b, x + a] = ch.b("oak_wood")


def planter(ch, m, d, chemin, R, X, Z, g):
    r, dens = ch.r, bruit((N, N), 46, g + 20, 2)
    poses, grille = [], {}
    essais = r.uniform(5, N - 5, (26000, 2))
    for x, z in essais:
        i, j = int(z), int(x)
        if d[i, j] < 5 or R[i, j] < BORD + 9 or chemin[i, j] < 3.6 or not m[i, j]:
            continue
        ecart = 5.2 + 2.6 * np.clip(.2 - dens[i, j], 0, 1.7)                    # des massifs serrés et des trouées
        if np.hypot(j - C - DEPART[0], i - C - DEPART[1]) < 11 or (abs(j - C - DEPART[0]) < 15 and i - C < DEPART[1] and R[i, j] > BORD + 9):   # la vue du départ reste ouverte
            continue
        if any(np.hypot(j - C - a, i - C - b) < 14 for a, b, _ in MERES) or any(np.hypot(j - C - a, i - C - b) < q + 1 for a, b, q in RONCIER) or ch.pris[int(ch.haut[i, j]) + 1:int(ch.haut[i, j]) + 4, i - 1:i + 2, j - 1:j + 2].any():
            continue
        case = (int(x // 10), int(z // 10))
        if any(np.hypot(x - a, z - b) < ecart for u in range(-1, 2) for v in range(-1, 2) for a, b in grille.get((case[0] + u, case[1] + v), [])):
            continue
        grille.setdefault(case, []).append((x, z))
        poses.append((j, i))
    for x, z in poses:
        q = r.random()
        H = int(r.integers(10, 13) if q < .45 else r.integers(15, 20) if q < .93 else r.integers(21, 26))
        cypres(ch, x, z, H, 1.75 + H * .045)
    return poses


def arbre_mere(ch, x, z, H):
    """Un très vieil arbre au tronc tordu, creux au pied, couvert de fleurs."""
    r, x, z = ch.r, x + C, z + C
    y0, bois = int(ch.haut[z, x]) + 1, ["dark_oak_wood", "oak_wood", "oak_wood", "dark_oak_wood"]
    a0 = r.uniform(0, 2 * np.pi)
    axe = [(x, y0 - 3, z), (x + np.cos(a0) * 1.5, y0 + H * .2, z + np.sin(a0) * 1.5), (x - np.cos(a0) * 2, y0 + H * .42, z - np.sin(a0) * 2), (x, y0 + H * .62, z)]
    ch.tube(axe, lambda t: 5 - 3 * t, bois)
    for i in range(9):                                                         # racines qui courent au sol
        a = a0 + 2 * np.pi * i / 9 + r.uniform(-.2, .2)
        L, P = r.uniform(8, 13), [(x + np.cos(a) * 3, y0 + 4.5, z + np.sin(a) * 3)]
        for q in (.45, .75, 1):
            u, w = x + np.cos(a + .25 * q) * L * q, z + np.sin(a + .25 * q) * L * q
            if ch.haut[int(w), int(u)]:
                P.append((u, ch.haut[int(w), int(u)] + (1.4 if q < .7 else .3), w))
        ch.tube(P, lambda t: 1.9 - 1.2 * t, bois)
    boules = [(x, y0 + H * .8, z, 9.5, 6)]
    for i in range(7):
        a, q = a0 + 2 * np.pi * i / 7 + r.uniform(-.2, .2), r.uniform(9, 13)
        u, w, h = x + np.cos(a) * q, z + np.sin(a) * q, y0 + H * r.uniform(.5, .78)
        ch.tube([(x, y0 + H * .4, z), ((x + u) / 2, h - 1, (z + w) / 2), (u, h, w)], lambda t: 1.8 - .9 * t, bois)
        boules.append((u, h + 1.5, w, r.uniform(5, 7), r.uniform(3.2, 4.4)))
    for u, h, w, q, e in boules:
        S, yy, zz, xx = ch.zone(u - q - 2, u + q + 2, h - e - 6, h + e + 2, w - q - 2, w + q + 2)
        n = ch.bruit(yy, zz, xx, 2.4)
        coque = ((xx - u) / q) ** 2 + ((yy - h) / np.where(yy < h, e * .75, e)) ** 2 + ((zz - w) / q) ** 2 + .28 * n
        tombe = (np.hypot(xx - u, zz - w) < q * .92) & (np.hypot(xx - u, zz - w) > q * .6) & (yy < h) & (ch.bruit(np.zeros(yy.shape), zz, xx, 1.1) > .75) & (yy > h - 5)     # guirlandes
        k = ((coque < 1) | tombe) & (ch.V[S] == 0)
        ch.V[S][k] = ch.melange(yy[k], zz[k], xx[k], [FEUILLES, FLEURIES, FEUILLES, FLEURIES, CERISIER], 2.2)
    S, yy, zz, xx = ch.zone(x - 2, x + 2, y0, y0 + 3, z, z + 8)                  # le creux, ouvert au sud
    ch.V[S] = 0
    for dx in (-2, 2):
        ch.V[y0 + 2, z, x + dx] = ch.b(LAMPE)
    return x - C, y0, z - C


def ronce(ch, P, q=1.25, epines=True, roses=1., bati=False):
    """Une ronce géante le long des points P : tige sombre, épines rousses, roses."""
    r = ch.r
    Q = ch.tube(P, lambda t: q * (1 - .45 * abs(2 * t - 1) ** 3), ["mangrove_wood", "dark_oak_wood", "dark_oak_wood", "spruce_wood"], bati=bati)
    if epines:
        for i in range(2, len(Q) - 2, 4):
            v = r.normal(size=3)
            t = Q[i + 1] - Q[i - 1]
            v -= t * (v @ t) / (t @ t + 1e-9)
            v /= np.linalg.norm(v) + 1e-9
            for s in np.arange(q * .8, q + 1.7, .5):
                x, y, z = np.round(Q[i] + v * s).astype(int)
                if 0 < y < NY - 1 and 0 < z < N and 0 < x < N and ch.V[y, z, x] == 0:
                    ch.V[y, z, x] = ch.b("stripped_mangrove_wood")
    for _ in range(int(len(Q) / 26 * roses + r.random() * roses)):
        x, y, z = Q[r.integers(3, len(Q) - 3)]
        fleur(ch, x + r.uniform(-1, 1), y + q + .6, z + r.uniform(-1, 1))
    return Q


def fleur(ch, x, y, z, t=1.6):
    c = str(ch.r.choice(["red_wool", "pink_wool", "red_wool"]))
    ch.boule(x, y, z, t, t * .8, t, c, vide_seul=True, bati=False)
    x, y, z = int(round(x)), int(round(y + t * .8)), int(round(z))
    if y < NY and ch.V[y, z, x] in (0, ch.b(c)):
        ch.V[y, z, x] = ch.b("magenta_wool")


def roncier(ch, x, z, q):
    r, n = ch.r, int(q * 1.15)
    for i in range(n):
        a, d0 = r.uniform(0, 2 * np.pi), q * np.sqrt(r.uniform(.02, .95))
        u, w, b, L = x + C + np.cos(a) * d0, z + C + np.sin(a) * d0, r.uniform(0, 2 * np.pi), r.uniform(10, 22)
        fin = (u + np.cos(b) * L, w + np.sin(b) * L)
        if not all(4 < v < N - 4 for v in fin) or not ch.haut[int(fin[1]), int(fin[0])] or np.hypot(fin[0] - C, fin[1] - C) < BORD + 5:
            continue
        h0, h1, H = ch.haut[int(w), int(u)], ch.haut[int(fin[1]), int(fin[0])], r.uniform(5, 6 + L * .45)
        e = r.uniform(-3, 3, 2)
        ronce(ch, [(u, h0 - 1, w), (u + np.cos(b) * L * .22 + e[0], h0 + H * .75, w + np.sin(b) * L * .22 + e[1]), (u + np.cos(b) * L * .6, max(h0, h1) + H, w + np.sin(b) * L * .6), (*[fin[0]], h1 - 1, fin[1])], r.uniform(.95, 1.7), roses=.8)


# ============================================================ le labyrinthe
CLE = np.array([[int(c) for c in l] for l in ("11111111", "00000001", "01111101", "01000101", "01011101", "01000001", "11111111")], bool)     # une grecque, motif de 8 sur 7


def ceinture(k):
    """Quel mur ? 0 : haie vive, 1 : vieille pierre, 2 : marbre."""
    return 0 if k >= 7 else 1 if k >= 4 else 2


def labyrinthe(ch, T, X, Z, R, g):
    V, r, y0 = ch.V, ch.r, BASE + 1
    A = np.arctan2(Z, X)
    mur, style, rayonnant = np.zeros((N, N), bool), np.zeros((N, N), int), np.zeros((N, N), bool)
    u = np.zeros((N, N))                                                       # position le long du mur, en blocs
    bord = np.zeros((N, N))                                                    # distance à l'axe du mur
    liens = T["liens"]
    L = dedale.lien
    ec = lambda a, b: (a - b + np.pi) % (2 * np.pi) - np.pi
    memes = lambda a, b: T["groupe"].get(a) is not None and T["groupe"].get(a) == T["groupe"].get(b)
    for k in range(ANNEAUX + 1):                                               # murs ronds
        S = np.abs(R - MUR[k]) < 1.55
        ouvert = np.zeros((N, N), bool)
        if k in (0, ANNEAUX):
            c = T["sortie"] if k == 0 else T["entree"]
            ouvert |= np.abs(ec(A, angle(*c))) * R < 3.6
        else:
            for j in range(CASES[k]):
                a = (k, j)
                for b in dedale.voisines(a):
                    if b[0] == k - 1 and L(a, b) in liens:
                        ouvert |= np.abs(ec(A, angle(k, j))) * R < (np.pi / CASES[k] * MUR[k] + .5 if memes(a, b) else 3.1)
            for nom, k0, j0 in dedale.COURS:                                   # entre deux cases d'une même cour, le mur rond tombe entièrement
                if k == k0 + 1:
                    n = 3 if CASES[k0] == 48 else 2
                    a0, a1 = angle(k0, j0) - .5 * 2 * np.pi / CASES[k0], angle(k0, j0 + n - 1) + .5 * 2 * np.pi / CASES[k0]
                    ouvert |= np.abs(ec(A, (a0 + a1) / 2)) < (a1 - a0) / 2 - 1.6 / MUR[k]
        S &= ~ouvert
        mur |= S
        style[S] = k
        u[S], bord[S] = (A * MUR[k])[S], (R - MUR[k])[S]
    for k in range(ANNEAUX):                                                   # murs en rayon
        for j in range(CASES[k]):
            if L((k, j), (k, (j + 1) % CASES[k])) in liens:
                continue
            a = angle(k, j) + np.pi / CASES[k]
            t, s = X * np.cos(a) + Z * np.sin(a), -X * np.sin(a) + Z * np.cos(a)
            S = (np.abs(s) < 1.55) & (t > MUR[k]) & (t < MUR[k + 1]) & ~mur
            mur |= S
            rayonnant |= S
            style[S] = k + (t[S] > milieu(k))
            u[S], bord[S] = t[S], s[S]
    dedans = R < BORD + 1.6
    # --- le sol
    q = bruit((N, N), 11, g + 30, 2) + r.normal(0, .3, (N, N))
    sols = [["moss_block", "grass_block", "podzol", "grass_block", "rooted_dirt", "coarse_dirt"], ["mossy_cobblestone", "cobblestone", "mossy_stone_bricks", "stone_bricks", "andesite", "moss_block"], ["polished_diorite", "calcite", "calcite", "diorite", "polished_andesite", "calcite"]]
    zone = np.clip(np.digitize(R + 2.5 * bruit((N, N), 8, g + 31, 1), [milieu(3), milieu(6)]), 0, 2)       # 0 marbre, 1 pierre, 2 haie
    rang = np.clip(((q + 1.9) / 3.8 * 6).astype(int), 0, 5)
    ids = np.array([[ch.b(b) for b in s] for s in sols])
    V[BASE][dedans] = ids[2 - zone, rang][dedans]
    # --- les murs
    zi, xi = np.nonzero(mur)
    cein = np.array([ceinture(k) for k in range(ANNEAUX + 1)])[style[zi, xi]]
    uu, bb = u[zi, xi], bord[zi, xi]
    creneau = bruit((N, N), 7, g + 32, 1)[zi, xi]
    H = np.select([cein == 0, cein == 1], [10 + np.round(.8 * creneau), 10 - np.clip(np.round(1.5 * np.clip(creneau - .7, 0, 2)), 0, 3)], 11 + 2 * (style[zi, xi] == 0)).astype(int)
    for y in range(0, 15):
        k = y < H
        yy = np.full(k.sum(), y0 + y)
        z, x, c, e, w, h = zi[k], xi[k], cein[k], np.abs(bb[k]), uu[k], H[k]
        n = ch.bruit(yy, z, x, 3.3)
        haie = ch.melange(yy, z, x, [FEUILLES, CHENE, FEUILLES, FLEURIES, FEUILLES, CHENE], 2.4)
        haie = np.where(y < 2 + (n > .4), ch.melange(yy, z, x, ["mossy_cobblestone", "mossy_stone_bricks", "cobblestone", "moss_block"], 2.6), haie)
        haie = np.where((e < .6) & (y < h - 1), ch.b("moss_block"), haie)       # une âme pleine : on ne voit pas à travers
        pierre = ch.melange(yy, z, x, ["mossy_stone_bricks", "stone_bricks", "cracked_stone_bricks", "stone_bricks", "andesite", "mossy_cobblestone"], 3.)
        pierre = np.where(y == 0, ch.b("cobbled_deepslate"), np.where((y == h - 1) & (creneau[k] < .5), ch.b("polished_andesite"), pierre))
        pierre = np.where((y >= h - 1) & (n > .5), ch.b("moss_block"), pierre)
        marbre = ch.melange(yy, z, x, ["polished_diorite", "calcite", "quartz_bricks", "smooth_quartz", "quartz_bricks", "calcite"], 3.4, .25)
        marbre = np.where(y == 0, ch.b("polished_andesite"), np.where(y == h - 1, ch.b("smooth_quartz"), marbre))
        if 2 <= y <= 8:                                                         # la grecque court tout le long du marbre
            f = CLE[8 - y, np.floor(w).astype(int) % 8]
            marbre = np.where(f & (e > .5), ch.b("pink_terracotta"), marbre)
        marbre = np.where((n > 1.35) & (y < 3), ch.b("mossy_cobblestone"), marbre)
        V[yy, z, x] = np.select([c == 0, c == 1], [haie, pierre], marbre)
        ch.pris[yy, z, x] = True
    # --- piliers engagés, avec une lampe : tous les quatorze blocs dans la pierre et le marbre
    for k in range(0, 7):
        n = int(2 * np.pi * MUR[k] / 14)
        for j in range(n):
            a = 2 * np.pi * (j + .5) / n
            for s in (-1, 1):
                x, z = int(round(C + (MUR[k] + 2 * s) * np.cos(a))), int(round(C + (MUR[k] + 2 * s) * np.sin(a)))
                x1, z1 = int(round(C + MUR[k] * np.cos(a))), int(round(C + MUR[k] * np.sin(a)))
                if not mur[z1, x1] or not mur[z1 - 1:z1 + 2, x1 - 1:x1 + 2].all() or mur[z, x]:
                    continue
                c = ceinture(k)
                V[y0:y0 + 9, z, x] = ch.b("quartz_pillar[axis=y]" if c == 2 else "polished_andesite")
                V[y0 + 4, z, x] = ch.b(LAMPE)
                V[y0 + 9, z, x] = ch.b("chiseled_quartz_block" if c == 2 else "chiseled_stone_bricks")
                ch.pris[y0:y0 + 10, z, x] = True
    for k in (7, 8, 9):                                                        # dans les haies, la lumière vient de quelques fleurs
        for j in range(int(MUR[k] / 4)):
            a = r.uniform(0, 2 * np.pi)
            s = 1 if r.random() < .5 else -1
            x, z = int(round(C + (MUR[k] + s) * np.cos(a))), int(round(C + (MUR[k] + s) * np.sin(a)))
            if mur[z, x]:
                V[y0 + int(r.integers(3, 6)), z, x] = ch.b(LAMPE)
    return mur, style


def porte(ch, z0):
    """La Porte du sud : deux pylônes, un linteau à grecque, un fronton brisé."""
    y, M = BASE + 1, ["polished_diorite", "calcite", "quartz_bricks", "smooth_quartz", "calcite"]
    z = z0 + C
    for s in (-1, 1):
        ch.boite(C + s * 8, y + 7.5, z, 3.4, 8.4, 3.4, M)
        ch.boite(C + s * 8, y + .5, z, 4.4, 1, 4.4, "polished_andesite")
        ch.boite(C + s * 8, y + 16, z, 4.4, .9, 4.4, "smooth_quartz")
        for f in (-1, 1):                                                      # la grecque, debout sur chaque pylône
            for i in range(14):
                for j in range(7):
                    if CLE[j, i % 8]:
                        ch.V[y + 1 + i, z + f * 3, C + s * 8 - 3 + j] = ch.b("pink_terracotta")
            ch.V[y + 8, z + f * 3, C + s * 8] = ch.b(LAMPE)
    ch.boite(C, y + 18.5, z, 12.4, 1.9, 3.2, M)
    for i in range(-12, 13):
        for f in (-1, 1):
            if CLE[1:6][(i * 0 + 2), (i + 12) % 8] or i % 4 == 0:
                ch.V[y + 18, z + f * 3, C + i] = ch.b("pink_terracotta")
    ch.boite(C, y + 21, z, 13.4, .6, 4.2, "smooth_quartz")
    S, yy, zz, xx = ch.zone(C - 13, C + 13, y + 22, y + 30, z - 3, z + 3)
    ch.remplir(S, (yy - y - 22 <= (13 - np.abs(xx - C)) * .5) & ~((xx - C > 3) & (yy - y > 23 + ch.bruit(yy, zz, xx, 2.) * 1.5)), M, yy, zz, xx)
    ch.boule(C - 1, y + 24, z + 3, 2.2, 2.2, 1.2, LAMPE)                          # l'œil du fronton
    ch.boule(C - 1, y + 24, z + 4, 1., 1.4, 1., "pink_terracotta")
    for s in (-1, 1):                                                          # deux ronces l'enlacent
        ronce(ch, [(C + s * 15, y - 2, z + 5), (C + s * 13, y + 7, z + 5), (C + s * 4, y + 15, z + 5), (C - s * 6, y + 21, z + 4), (C - s * 13, y + 17, z + 5)], 1.15, roses=1.2)


def arene(ch, X, Z, R, g):
    """L'arène : un sol de marbre, dix colonnes pour se cacher, deux marches au milieu. Les colonnes dépassent des murs : on les voit de loin."""
    V, r, y = ch.V, ch.r, BASE + 1
    A = np.arctan2(Z, X)
    dans = R < COEUR - 1.4
    sol = np.where((R.astype(int) // 3) % 2 == 0, ch.b("calcite"), ch.b("polished_diorite"))
    clef = CLE[np.clip((R - 21).astype(int), 0, 6), np.floor(A * 24 / np.pi * 4).astype(int) % 8] & (R >= 21) & (R < 28)
    sol = np.where(clef, ch.b("pink_terracotta"), sol)
    sol = np.where(np.abs(R - 19.5) < .6, ch.b("smooth_quartz"), sol)
    sol = np.where((bruit((N, N), 9, g + 40, 2) + r.normal(0, .3, (N, N)) > 1.25), ch.b("snow_block"), sol)
    V[BASE][dans] = sol[dans]
    for q, h in ((9.5, 1), (7.5, 2)):                                          # deux marches
        k = R < q
        V[BASE + h][k] = np.where(R > q - 1.2, ch.b("smooth_quartz"), np.where((np.floor(A * 8 / np.pi) % 2 == 0), ch.b("calcite"), ch.b("pink_terracotta") if h == 2 else ch.b("polished_diorite")))[k]
    k = R < 2.6
    V[BASE + 2][k] = ch.b(LAMPE)
    colonnes = []
    for i in range(10):
        a = 2 * np.pi * (i + .5) / 10 + .02
        x, z, H = C + 19.5 * np.cos(a), C + 19.5 * np.sin(a), [24, 9, 24, 24, 6, 24, 24, 13, 24, 5][i]
        S, yy, zz, xx = ch.zone(x - 4, x + 4, y - 1, y + H + 3, z - 4, z + 4)
        q, h = np.hypot(xx - x, zz - z), yy - y
        fut = (q < 2.35) & (h < H - (H < 24) * (1.2 * ch.bruit(yy, zz, xx, 2.) + (xx - x) * .6))
        fut &= np.logical_and.accumulate(fut | (h < 0), axis=0)               # une colonne cassée ne garde rien en l'air
        ch.remplir(S, fut & (h >= 0), "quartz_pillar[axis=y]", yy, zz, xx)
        ch.remplir(S, (q < 3.3) & (h == 0), "smooth_quartz", yy, zz, xx)
        if H == 24:
            ch.remplir(S, (q < 3.3) & (h == 23), "chiseled_quartz_block", yy, zz, xx)
            ch.remplir(S, (np.maximum(np.abs(xx - x), np.abs(zz - z)) < 3.6) & (h == 24), "smooth_quartz", yy, zz, xx)
        else:                                                                  # le morceau tombé
            b = a + .32
            ch.tube([(C + 25 * np.cos(a), y + 1.6, C + 25 * np.sin(a)), (C + 25.5 * np.cos(b), y + 1.6, C + 25.5 * np.sin(b))], 2., ["quartz_pillar[axis=y]", "calcite"])
        colonnes.append((x - C, z - C, H))
    for i in (2, 5):                                                          # deux architraves tiennent encore
        a, b = [2 * np.pi * (j + .5) / 10 + .02 for j in (i, i + 1)]
        p, q = np.array([np.cos(a), np.sin(a)]) * 19.5, np.array([np.cos(b), np.sin(b)]) * 19.5
        c, l = (p + q) / 2, np.hypot(*(q - p))
        ch.boite(C + c[0], y + 26, C + c[1], l / 2 + 3, 1.2, 1.7, ["polished_diorite", "calcite", "smooth_quartz"], lacet=-np.degrees(np.arctan2(q[1] - p[1], q[0] - p[0])))
    return colonnes


# ------------------------------------------------------------ les quatre cours
def centre_cour(k, j):
    n = 3 if CASES[k] == 48 else 2
    a = (angle(k, j) + angle(k, j + n - 1)) / 2
    return a, MUR[k + 1]


def taureau(ch, x, y, z, a):
    """Un taureau de cuivre, tête basse, prêt à charger. a : lacet, la tête du côté -z."""
    M, D = ["waxed_oxidized_copper", "waxed_weathered_copper", "waxed_oxidized_copper"], "waxed_oxidized_cut_copper"
    ca, sa = np.cos(a), np.sin(a)
    P = lambda u, v, w: (x + u * ca + w * sa, y + v, z - u * sa + w * ca)
    l = np.degrees(a)
    ch.boite(x, y + .5, z, 4.6, 1, 7.6, ["polished_andesite", "stone_bricks", "mossy_stone_bricks"], lacet=l)
    ch.boite(*P(0, 8.2, 3), 2.3, 2.3, 3.6, M, lacet=l)
    ch.boite(*P(0, 9.2, -2.4), 3., 3.2, 2.8, M, lacet=l, tangage=-8)
    ch.boite(*P(0, 11.4, -2), 2., 1.4, 2.2, D, lacet=l)
    ch.boite(*P(0, 7.8, -6.4), 1.7, 1.9, 2.2, M, lacet=l, tangage=28)
    ch.boite(*P(0, 5.9, -8.2), 1.2, 1.1, 1.2, D, lacet=l)
    for s in (-1, 1):
        ch.tube([P(s * 1.6, 9.4, -6.6), P(s * 4, 10, -7), P(s * 5, 11.4, -8.6), P(s * 4.4, 12.6, -10)], lambda t: 1.05 - .4 * t, ["calcite", "bone_block"])
        ch.boite(*P(s * 1.8, 3.6, -2.8), .95, 3.2, .95, M, lacet=l)
        ch.boite(*P(s * 1.5, 3.6, 5), .95, 3.2, .95, M, lacet=l)
        ch.V[tuple(int(round(v)) for v in (lambda p: (p[1], p[2], p[0]))(P(s * 1.6, 8.6, -7.6)))] = ch.b(LAMPE)
    ch.tube([P(0, 9.4, 6.4), P(0, 8, 8.2), P(1, 4.5, 8.6), P(1.4, 3, 8)], .6, D)


def main_geante(ch, x, y, z, a):
    """Une main de marbre qui sort de terre et cherche le ciel."""
    M = ["polished_diorite", "calcite", "smooth_quartz", "calcite", "diorite"]
    ca, sa = np.cos(a), np.sin(a)
    P = lambda u, v, w: (x + u * ca + w * sa, y + v, z - u * sa + w * ca)
    ch.tube([P(0, -3, 0), P(0, 3, .4), P(0, 6, 0)], lambda t: 2.9 - .5 * t, M)
    ch.boite(*P(0, 9, 0), 4., 3.8, 1.9, M, lacet=np.degrees(a))
    for i, (u, h, w) in enumerate(((-3.3, 6.5, .6), (-1.1, 9, 0), (1.2, 8.4, 0), (3.3, 6.4, .5))):
        ch.tube([P(u, 11.5, 0), P(u * 1.2, 12 + h * .45, -.4 + w), P(u * 1.3, 12 + h * .8, -2.4), P(u * 1.15, 12 + h * .82 - (i == 3) * 2, -4.6)], lambda t: 1.3 - .3 * t, M)
    ch.tube([P(3.4, 7, 0), P(6.2, 9, -1), P(7, 12, -2.4), P(6, 13.6, -3.8)], lambda t: 1.5 - .4 * t, M)
    ronce(ch, [P(-6, -1, 3), P(-3.5, 4, 3.4), P(3.5, 6.5, 2.6), P(4.6, 9, -2.8), P(-3, 11, -3)], .9, roses=1.5)


def visage(ch, x, y, z, a):
    """Une tête de marbre à moitié enterrée, penchée, les yeux grands ouverts."""
    M = ["polished_diorite", "calcite", "smooth_quartz", "calcite", "diorite"]
    ca, sa, l = np.cos(a), np.sin(a), np.degrees(a)
    P = lambda u, v, w: (x + u * ca + w * sa, y + v, z - u * sa + w * ca)
    ch.boule(*P(0, 5, .5), 5.4, 8, 5.6, M)
    ch.boite(*P(0, 3.4, -4), 3., 5, 1.4, M, lacet=l)
    ch.boite(*P(0, 8.6, -5.2), 4.3, .9, 1.1, "smooth_quartz", lacet=l)
    ch.boite(*P(0, 5.6, -6), .8, 3, 1.1, "smooth_quartz", lacet=l)
    ch.boite(*P(0, 1.3, -5.5), 1.8, .9, .8, "polished_blackstone", lacet=l)
    for s in (-1, 1):
        ch.boite(*P(s * 2.4, 6.8, -5.1), 1.3, .9, .8, "polished_blackstone", lacet=l)
        p = P(s * 2.4, 6.8, -5.9)
        ch.V[int(round(p[1])), int(round(p[2])), int(round(p[0]))] = ch.b(LAMPE)
    for i in range(9):                                                         # la coiffe : des mèches qui se tordent déjà
        b = np.pi * (i / 8)
        u = 5 * np.cos(b)
        ch.tube([P(u, 6 + 6 * np.sin(b), 1), P(u * 1.5, 8 + 7 * np.sin(b), .4 + (i % 2)), P(u * 1.45 + (i % 2) * 2 - 1, 7 + 9.5 * np.sin(b), -2.2)], lambda t: 1.35 - .5 * t, ["diorite", "polished_andesite", "andesite"])


def rosier(ch, x, y, z, a):
    """Le plus vieux rosier de l'île : un nœud de ronces et une rose grande comme une maison."""
    r = ch.r
    for i in range(7):
        b = 2 * np.pi * i / 7 + a
        ch_r = r.uniform(5, 7.5)
        ronce(ch, [(x + ch_r * np.cos(b), y - 2, z + ch_r * np.sin(b)), (x + ch_r * .9 * np.cos(b + .5), y + 4, z + ch_r * .9 * np.sin(b + .5)), (x + 1.6 * np.cos(b + 1.4), y + 8.5, z + 1.6 * np.sin(b + 1.4)), (x + .6 * np.cos(b + 2), y + 13, z + .6 * np.sin(b + 2))], 1.25, roses=.5)
    for q, h, c in ((6., 14.4, "red_wool"), (4.6, 15.6, "pink_wool"), (3., 16.8, "red_wool"), (1.5, 18, "magenta_wool")):
        S, yy, zz, xx = ch.zone(x - q - 1, x + q + 1, h + y - 2, h + y + 2, z - q - 1, z + q + 1)
        b = np.arctan2(zz - z, xx - x)
        e = np.hypot(xx - x, zz - z)
        petale = q * (.84 + .16 * np.cos(5 * b + h))
        ch.remplir(S, (e < petale) & (np.abs(yy - y - h - .09 * e ** 1.5 + 1) < 1.2), c, yy, zz, xx)


def cours(ch, T):
    out = []
    for nom, k, j in dedale.COURS:
        a, q = centre_cour(k, j)
        x, z, y = C + q * np.cos(a), C + q * np.sin(a), BASE + 1
        vers = a if False else np.arctan2(-np.cos(a), -np.sin(a))              # le lacet qui tourne le visage vers le centre de l'île ou le couloir
        {"taureau": taureau, "main": main_geante, "visage": visage, "rosier": rosier}[nom](ch, x, y, z, a + np.pi / 2 if nom == "taureau" else np.pi - (a + np.pi / 2) + np.pi if nom == "visage" else a)
        out.append((nom, q * np.cos(a), q * np.sin(a), a))
    return out


def ronces_du_dedale(ch, mur, T, R, g):
    """Les ronces débordent de la forêt : elles passent par-dessus les haies, puis se font rares."""
    r = ch.r
    for k, n in ((9, 13), (8, 11), (7, 9), (6, 6), (5, 4)):
        for _ in range(n):
            a = r.uniform(0, 2 * np.pi)
            if k == 9 and abs((a - np.pi / 2 + np.pi) % (2 * np.pi) - np.pi) < .2:
                continue
            b, e, y = a + r.uniform(.05, .14) * r.choice([-1, 1]), r.uniform(5.2, 7), BASE + 1
            p = lambda q, t, h: (C + q * np.cos(t), y + h, C + q * np.sin(t))
            m = MUR[k]
            ronce(ch, [p(m + 3.2, a, -2), p(m + 2.6, a, 7), p(m, (a + b) / 2, 11 + r.uniform(1, 3.5)), p(m - e * .5, b, 9), p(m - 2.8, b + (b - a) * .2, -2)], r.uniform(.9, 1.3), roses=.9)


def garnir(ch, m, chemin, R, g):
    """Herbes, fougères, pétales et rosiers, là où le sol est vivant et l'air libre."""
    V, r, haut = ch.V, ch.r, np.where(R < BORD + 2, BASE, ch.haut)
    zi, xi = np.nonzero(m)
    y = haut[zi, xi]
    vivant = np.isin(V[y, zi, xi], [ch.b(b) for b in ("grass_block", "moss_block", "podzol", "rooted_dirt")]) & (V[y + 1, zi, xi] == 0)
    n, q, t = bruit((N, N), 13, g + 50, 2)[zi, xi], r.random(len(zi)), r.random(len(zi))
    f = np.array(["north", "south", "east", "west"])[r.integers(0, 4, len(zi))]
    herbe = vivant & (q < .16 + .1 * n)
    V[y[herbe] + 1, zi[herbe], xi[herbe]] = np.where(t[herbe] < .72, ch.b("short_grass"), ch.b("fern"))
    petale = vivant & ~herbe & (n > 1.3) & (q > .55)
    for d in ("north", "south", "east", "west"):
        k = petale & (f == d)
        V[y[k] + 1, zi[k], xi[k]] = ch.b(f"pink_petals[facing={d},flower_amount={int(r.integers(2, 5))}]")
    buisson = vivant & ~herbe & ~petale & (q > .992) & (V[y + 2, zi, xi] == 0)
    V[y[buisson] + 1, zi[buisson], xi[buisson]] = ch.b("rose_bush[half=lower]")
    V[y[buisson] + 2, zi[buisson], xi[buisson]] = ch.b("rose_bush[half=upper]")


def breche(ch, a=-2.2):
    """Au nord-ouest, un pan de haie s'est effondré : une seconde entrée, pour qui a fait le tour de la forêt."""
    y, x, z = BASE + 1, C + BORD * np.cos(a), C + BORD * np.sin(a)
    S, yy, zz, xx = ch.zone(x - 9, x + 9, y, y + 16, z - 9, z + 9)
    u = (xx - x) * -np.sin(a) + (zz - z) * np.cos(a)
    v = (xx - x) * np.cos(a) + (zz - z) * np.sin(a)
    k = (np.abs(u) < 2.6 + .35 * (yy - y) + .8 * ch.bruit(yy, zz, xx, 2.4)) & (np.abs(v) < 3.2)
    ch.V[S][k] = 0
    ch.pris[S][k] = False
    k &= (yy - y < 1) & (ch.bruit(yy, zz, xx, 1.6) > .9)
    ch.V[S][k] = ch.b("mossy_cobblestone")
    for s in (-1, 1):
        t = np.array([-np.sin(a), np.cos(a)]) * s
        o = np.array([np.cos(a), np.sin(a)])
        p = lambda i, j, h: (x + t[0] * i + o[0] * j, y + h, z + t[1] * i + o[1] * j)
        ronce(ch, [p(6, 5, -2), p(6.5, 1, 6), p(3, 0, 10.5), p(-3.5, -1, 9), p(-7, -3.4, -2)] if s > 0 else [p(5.5, -4, -2), p(5, 1, 8), p(0, 2.4, 12.5), p(-6, 5, -1)], 1.1, roses=1.4)
    return x - C, z - C


def fabriquer(g):
    noms = ["air"]
    V = np.zeros((NY, N, N), np.uint16)
    m, d, haut, bas, X, Z, R = relief(g)
    chemin = sentiers(X, Z, R)
    ch = Chantier(V, noms, haut, g + 100)
    peindre(ch, m, d, haut, bas, X, Z, R, chemin, g)
    graine, T = dedale.choisir()
    mur, style = labyrinthe(ch, T, X, Z, R, g)
    colonnes = arene(ch, X, Z, R, g)
    lieux = cours(ch, T)
    porte(ch, BORD)
    ronces_du_dedale(ch, mur, T, R, g)
    trou = breche(ch)
    meres = [arbre_mere(ch, *q) for q in MERES]
    for q in RONCIER:
        roncier(ch, *q)
    rochers(ch, d, chemin, R)
    arbres = planter(ch, m, d, chemin, R, X, Z, g)
    garnir(ch, m, chemin, R, g)
    # rien ne doit boucher un couloir sur le bon chemin : on dégage deux blocs de large sur trois de haut
    plante = np.isin(V, [i for i, n in enumerate(noms) if n.split("[")[0] in ("short_grass", "fern", "pink_petals", "rose_bush")])
    enterre = np.zeros(V.shape, bool)
    enterre[:-1] = (V[1:] > 0) & ~plante[1:] & (V[:-1] == noms.index("grass_block"))
    V[enterre] = noms.index("dirt")
    pend = np.zeros(V.shape, bool)
    pend[1:] = plante[1:] & (V[:-1] == 0)
    V[pend] = 0
    # les miettes qui flottent : quelques feuilles détachées de leur arbre
    groupes, _ = ni.label(V > 0, np.ones((3, 3, 3)))
    taille = np.bincount(groupes.ravel())
    V[(groupes > 0) & (taille[groupes] < 40)] = 0
    return V, noms, m, haut, ch, T, dict(mur=mur, colonnes=colonnes, lieux=lieux, breche=trou, meres=meres, arbres=arbres)


def plan(V, noms, chemin):
    K = np.array([COULEURS.get(n.split("[")[0], (255, 0, 255)) for n in noms], float)
    dessus = V.shape[0] - 1 - np.argmax((V > 0)[::-1], 0)
    vide = ~(V > 0).any(0)
    im = K[np.take_along_axis(V, dessus[None], 0)[0]]
    im *= np.clip(1 + .07 * (np.roll(dessus, 1, 0) * -1. + dessus), .55, 1.35)[..., None]
    im[vide] = COULEURS["air"]
    Image.fromarray(np.clip(np.concatenate([im, K[V[::-1, C]]]), 0, 255).astype(np.uint8)).resize((N * 3, (N + V.shape[0]) * 3), Image.NEAREST).save(chemin)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--graine", type=int, default=7)
    p.add_argument("--sans-monde", action="store_true", help="seulement les images et terrain-rosepine.npz, pour régler")
    a = p.parse_args()
    V, noms, m, haut, ch, T, L = fabriquer(a.graine)
    print("couleurs manquantes", [n for n in noms if n.split("[")[0] not in COULEURS])
    plan(V, noms, ICI / "images/plan.png")
    x, z = DEPART
    y = int(haut[z + C, x + C]) + 1
    lab = {"solution": T["solution"], "liens": sorted(T["liens"]), "bouts": T["bouts"], "longueur": T["longueur"], "cours": [(n, float(u), float(w), float(q)) for n, u, w, q in L["lieux"]], "colonnes": [[float(v) for v in c] for c in L["colonnes"]],
           "breche": [float(v) for v in L["breche"]], "meres": [[int(v) for v in q] for q in L["meres"]], "ronciers": RONCIER}
    np.savez_compressed(ICI.parent / "terrain-rosepine.npz", volume=V, noms=np.array(noms), terre=m, haut=haut, coin=np.array([-C, 0, -C]), mur=L["mur"], infos=json.dumps(lab))
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    fiche["depart"] = {"x": x, "y": y, "z": z, "yaw": 180}
    (ICI / "ile.json").write_text(json.dumps(fiche, ensure_ascii=False, indent=2) + "\n", "utf8")
    print(len(L["arbres"]), "cyprès ; chemin du labyrinthe", round(T["longueur"]), "blocs ; départ", x, y, z, "; hauteur max", int(np.nonzero((V > 0).any((1, 2)))[0].max()), ";", int((V > 0).sum()), "blocs")
    if not a.sans_monde:
        ecrire_monde(V, noms, ICI.parent / "Portalrush-pierrame/monde", ICI / "monde", fiche["nom"], (x, y, z, 180), (-C, 0, -C))
