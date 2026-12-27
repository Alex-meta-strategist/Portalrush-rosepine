# Ronce, animation « death », pose 4
scoreboard players set @s moteur.pose 5
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.4655f,-0.59995f,-0.5136f],left_rotation:[-0.3366f,-0.0501f,-0.1522f,0.9279f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5368f,0.06575f,-0.974f],left_rotation:[-0.8478f,0.0049f,-0.1406f,0.5114f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1954f,-0.13285f,-0.6219f],left_rotation:[-0.6833f,0.0111f,0.5991f,0.4173f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.2748f,-0.65725f,0.2437f],left_rotation:[0.1088f,0.0673f,-0.9845f,-0.1196f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.9615f,-0.38995f,0.0172f],left_rotation:[-0.41f,0.059f,-0.8062f,0.4225f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
