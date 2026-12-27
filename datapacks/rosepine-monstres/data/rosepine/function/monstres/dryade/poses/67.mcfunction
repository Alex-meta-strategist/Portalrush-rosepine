# Dryade, animation « racines », pose 5
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.179f,0.21248f,-0.1205f],left_rotation:[-0.9891f,0.1201f,-0.0187f,-0.0833f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1791f,0.21238f,-0.1217f],left_rotation:[-0.989f,-0.12f,0.0185f,-0.0847f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
