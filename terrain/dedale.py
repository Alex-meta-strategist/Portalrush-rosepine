"""Le tracé du labyrinthe de Rosépine : des anneaux coupés en cases, un seul long chemin vers le centre, quelques boucles.

Rien n'est posé ici, on décide seulement des murs. Angles en radians : 0 = est, pi/2 = sud. Une case s'appelle (anneau, rang).
"""
from collections import deque

import numpy as np

COEUR, PAS, ANNEAUX = 31, 9, 9                                # rayon de l'arène, largeur d'un anneau (couloir 6 + mur 3), nombre d'anneaux
MUR = [COEUR + PAS * k for k in range(ANNEAUX + 1)]           # rayon de chaque mur rond, du centre vers le bord
CASES = [12, 12, 24, 24, 24, 24, 48, 48, 48]
COURS = [("taureau", 6, 26), ("rosier", 6, 45), ("main", 3, 9), ("visage", 3, 17)]      # nom, premier anneau, rang : une cour ouvre deux anneaux sur deux ou trois cases
angle = lambda k, j: 2 * np.pi * j / CASES[k]
milieu = lambda k: MUR[k] + PAS / 2


def voisines(c):
    k, j = c
    n = CASES[k]
    V = [(k, (j + 1) % n), (k, (j - 1) % n)]
    for l in (k - 1, k + 1):
        if 0 <= l < ANNEAUX:
            m = CASES[l]
            if m == n:
                V.append((l, j))
            elif m > n:
                V.append((l, j * m // n))
            elif j % (n // m) == 0:
                V.append((l, j * m // n))
    return V


lien = lambda a, b: (a, b) if a < b else (b, a)
def longueur(a, b):
    if a[0] != b[0]:
        return PAS
    return 2 * np.pi / CASES[a[0]] * milieu(a[0])


def chemins(liens, depart):
    """Distance et case précédente depuis le départ (toutes les marches comptent en blocs)."""
    import heapq
    A = {}
    for a, b in liens:
        A.setdefault(a, []).append(b)
        A.setdefault(b, []).append(a)
    D, P, F = {depart: 0.}, {depart: None}, [(0., depart)]
    while F:
        d, a = heapq.heappop(F)
        if d > D[a]:
            continue
        for b in A.get(a, []):
            e = d + longueur(a, b)
            if e < D.get(b, 1e9):
                D[b], P[b] = e, a
                heapq.heappush(F, (e, b))
    return D, P, A


def remonter(P, c):
    L = []
    while c is not None:
        L.append(c)
        c = P[c]
    return L[::-1]


def cour(nom, k, j):
    n = 3 if CASES[k] == 48 else 2
    return [(l, (j + i) % CASES[k]) for l in (k, k + 1) for i in range(n)]


def tracer(graine):
    r = np.random.default_rng(graine)
    entree, sortie = (ANNEAUX - 1, CASES[-1] // 4), (0, 3 * CASES[0] // 4)      # on entre par le sud, l'arène s'ouvre au nord
    liens, vu = set(), set()
    for nom, k, j in COURS:                                                     # les cours d'abord : tout y communique
        C = cour(nom, k, j)
        for a in C:
            liens |= {lien(a, b) for b in voisines(a) if b in C}
    groupe = {c: C[0] for C in (cour(*q) for q in COURS) for c in C}
    membres = {}
    for c, g in groupe.items():
        membres.setdefault(g, []).append(c)
    pile = [entree]
    vu.add(entree)
    while pile:                                                                 # on creuse surtout au bout, parfois au hasard : couloirs longs, quelques bras
        i = len(pile) - 1 if r.random() < .8 else int(r.integers(len(pile)))
        a = pile[i]
        N = [b for b in voisines(a) if b not in vu]
        if not N:
            pile.pop(i)
            continue
        poids = np.array([1.5 if b[0] == a[0] else 1. for b in N])
        b = N[r.choice(len(N), p=poids / poids.sum())]
        liens.add(lien(a, b))
        for c in membres.get(groupe.get(b), [b]):
            vu.add(c)
            pile.append(c)
    D, P, A = chemins(liens, entree)
    sol = remonter(P, sortie)
    # des boucles : la moitié des culs-de-sac s'ouvrent, sans jamais raccourcir le vrai chemin de plus de 12 %
    but, bouts = D[sortie], [c for c in A if len(A[c]) == 1 and c not in (entree, sortie)]
    r.shuffle(bouts)
    ouverts = 0
    for c in map(tuple, bouts):
        if ouverts >= len(bouts) * .5:
            break
        for b in r.permutation(len(voisines(c))):
            l = lien(c, voisines(c)[b])
            if l in liens or groupe.get(l[0], 0) == groupe.get(l[1], 1):
                continue
            E, _, _ = chemins(liens | {l}, entree)
            if E[sortie] >= but * .88:
                liens.add(l)
                ouverts += 1
                break
    D, P, A = chemins(liens, entree)
    sol = remonter(P, sortie)
    return dict(liens=liens, entree=entree, sortie=sortie, solution=sol, longueur=D[sortie], distance=D, bouts=[c for c in A if len(A[c]) == 1 and c not in (entree, sortie)], groupe=groupe)


def choisir(vise=520, essais=400, base=0):
    """Le tracé dont le chemin est long, passe par les trois ceintures et longe au moins deux cours."""
    mieux = None
    for g in range(base, base + essais):
        T = tracer(g)
        s = T["solution"]
        cours = len({T["groupe"][c] for c in s if c in T["groupe"]})
        par = np.bincount([c[0] for c in s], minlength=ANNEAUX)
        note = -abs(T["longueur"] - vise) / 60 + 1.5 * min(cours, 2) + .5 * (par >= 2).sum() - 1.2 * (par.max() > 11)
        if mieux is None or note > mieux[0]:
            mieux = (note, g, T)
    return mieux[1], mieux[2]


if __name__ == "__main__":
    g, T = choisir()
    print(g, round(T["longueur"]), "blocs,", len(T["solution"]), "cases,", len(T["bouts"]), "culs-de-sac", T["solution"])
