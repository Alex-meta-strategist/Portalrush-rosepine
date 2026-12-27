# Ronce, animation « fouet », pose 4
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.6252f,-1.44933f,-1.4569f],left_rotation:[-0.612f,-0.0516f,0.0681f,0.7862f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6882f,-0.97283f,-1.9317f],left_rotation:[-0.3735f,-0.0307f,0.0806f,0.9236f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/ronce/coup/fouet_6
