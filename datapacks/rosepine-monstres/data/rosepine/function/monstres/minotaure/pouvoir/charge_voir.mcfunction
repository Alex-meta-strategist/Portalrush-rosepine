# Minotaure. Ne charge que s'il voit sa proie : sinon il s'arrête là.
tag @n[tag=moteur.proie,distance=..24] add rosepine.monstres.vise
function rosepine:monstres/vue/chercher
tag @e[tag=rosepine.monstres.vise] remove rosepine.monstres.vise
execute if score #vu moteur.var matches 0 on passengers if entity @s[tag=moteur.racine] run function rosepine:monstres/minotaure/fin_action
