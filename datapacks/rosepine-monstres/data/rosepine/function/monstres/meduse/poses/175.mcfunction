# Méduse, animation « regard », pose 25
scoreboard players set @s moteur.pose 176
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0262f,0.53767f,0.2438f],left_rotation:[0.2029f,0.0258f,-0.0406f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7743f,0.23027f,-0.4414f],left_rotation:[-0.5501f,0.3884f,-0.4711f,0.5697f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2394f,0.16617f,-0.5017f],left_rotation:[-0.4708f,0.2185f,-0.3042f,0.7988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/regard_46
