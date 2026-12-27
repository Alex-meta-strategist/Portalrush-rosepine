# Ronce, animation « death », pose 8
scoreboard players set @s moteur.pose 9
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5912f,0.16999f,-0.2186f],left_rotation:[-0.6596f,0.0091f,-0.1614f,0.734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0891f,-0.10361f,-0.0196f],left_rotation:[-0.5454f,-0.0527f,0.5807f,0.6021f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
