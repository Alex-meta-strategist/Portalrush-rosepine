# Dryade, animation « racines », pose 12
scoreboard players set @s moteur.pose 75
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1375f,-2.11605f,0.1443f],left_rotation:[0.0021f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
