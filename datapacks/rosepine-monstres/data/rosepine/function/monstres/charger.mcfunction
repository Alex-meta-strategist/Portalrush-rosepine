# Au chargement : les barres de vie des chefs, et les compteurs des pouvoirs.
scoreboard objectives add rosepine.monstres.fin dummy
# temps passé à regarder Méduse, puis instant où la pierre cède
scoreboard objectives add rosepine.monstres.pierre dummy
scoreboard objectives add rosepine.monstres.libre dummy
# instant jusqu'où un bouclier compte comme levé
scoreboard objectives add rosepine.monstres.bouclier dummy
scoreboard players add #ros_trait moteur.var 0
scoreboard players add #ros_racine moteur.var 0
bossbar add rosepine:monstres/meduse {text:"Méduse",color:"gold",bold:true}
bossbar set rosepine:monstres/meduse name ["",{text:"Méduse",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set rosepine:monstres/meduse color red
bossbar set rosepine:monstres/meduse style notched_10
bossbar set rosepine:monstres/meduse max 820
bossbar set rosepine:monstres/meduse players
