# Minotaure, animation « charge », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3125f,-2.23333f,-0.0129f],left_rotation:[-0.3462f,0f,0f,0.9382f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3125f,-2.60183f,-0.0475f],left_rotation:[0.5749f,0f,0f,0.8182f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3125f,-2.76823f,-0.2178f],left_rotation:[0.1217f,0f,0f,0.9926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-2.37653f,0.5401f],left_rotation:[-0.5103f,0f,0f,0.86f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
