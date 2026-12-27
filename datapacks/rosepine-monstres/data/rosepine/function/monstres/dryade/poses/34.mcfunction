# Dryade, animation « death », pose 17
scoreboard players set @s moteur.pose 35
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1405f,-1.93125f,0.3815f],left_rotation:[0.4902f,-0.2986f,-0.2231f,0.7879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #minecraft:air run tp @s ~ ~-0.5 ~
