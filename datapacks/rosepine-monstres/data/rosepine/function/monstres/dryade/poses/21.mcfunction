# Dryade, animation « death », pose 4
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0051f,-1.22958f,-0.1471f],left_rotation:[-0.3344f,-0.0108f,0.0286f,0.942f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #minecraft:air run tp @s ~ ~-0.5 ~
