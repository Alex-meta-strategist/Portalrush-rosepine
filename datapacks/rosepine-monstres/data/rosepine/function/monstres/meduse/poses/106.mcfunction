# Méduse, animation « idle », pose 7
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.6836f,0.19468f,0.2526f],left_rotation:[-0.3626f,0.0442f,-0.3504f,0.8624f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.373f,0.49658f,-0.1038f],left_rotation:[-0.4075f,-0.0224f,-0.1403f,0.9021f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
