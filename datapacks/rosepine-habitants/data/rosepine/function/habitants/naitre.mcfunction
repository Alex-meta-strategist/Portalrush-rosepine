# Installe un monstre endormi à son poste.  Arguments : n (numéro du poste), monstre (son dossier)
$scoreboard players set #p$(n) rosepine.etat 1
$scoreboard players set #p$(n) rosepine.absent 0
$scoreboard players set #poste moteur.var $(n)
scoreboard players remove #budget rosepine.var 1
$function gardes:placer {monstre:"$(monstre)"}
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add rosepine.habitant
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add rosepine.v2
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau,tag=rosepine.monstres.racine.meduse] add gardes.chef
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] remove gardes.nouveau
