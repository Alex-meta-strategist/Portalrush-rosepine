# Au chargement du monde ou après /reload.
scoreboard objectives add rosepine.armes.var dummy
# clics droits avec le sceptre ou la tête (pour le jeu, des carottes sur un bâton)
scoreboard objectives add rosepine.armes.clic minecraft.used:minecraft.carrot_on_a_stick
# instant du prochain pouvoir possible, puis de la prochaine sève et du prochain regard
scoreboard objectives add rosepine.armes.pouvoir dummy
scoreboard objectives add rosepine.armes.seve dummy
scoreboard objectives add rosepine.armes.regard dummy
# coups portés avec le Labrys
scoreboard objectives add rosepine.armes.coups dummy
scoreboard players add #t rosepine.armes.var 0
