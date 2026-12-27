# Une cible (étiquette rosepine.monstres.vise) est-elle visible depuis les yeux de celui qui exécute ? Réponse dans #vu moteur.var.
scoreboard players set #vu moteur.var 0
scoreboard players set #pas moteur.var 0
execute anchored eyes facing entity @n[tag=rosepine.monstres.vise,distance=..48] eyes positioned ^ ^ ^.6 run function rosepine:monstres/vue/avancer
