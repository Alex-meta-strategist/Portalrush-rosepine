# Dryade, animation « death », pose 16
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0081f,-1.81496f,1.4458f],left_rotation:[0.5823f,-0.2635f,-0.2765f,0.7177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1996f,-1.67316f,1.0346f],left_rotation:[0.5673f,-0.2698f,-0.2683f,0.7303f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #minecraft:air run tp @s ~ ~-0.5 ~
