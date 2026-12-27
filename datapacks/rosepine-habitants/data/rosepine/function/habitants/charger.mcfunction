# Au chargement : prépare les compteurs et lance la boucle.
scoreboard objectives add rosepine.var dummy
scoreboard objectives add rosepine.etat dummy
scoreboard objectives add rosepine.absent dummy
execute unless score #peuplee rosepine.var matches 1 run function rosepine:habitants/tous_presents
schedule function rosepine:habitants/boucle 2s replace
