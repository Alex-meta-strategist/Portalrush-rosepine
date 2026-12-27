# Méduse, animation « idle », pose 16
scoreboard players set @s moteur.pose 116
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.5436f,0.21697f,0.5738f],left_rotation:[-0.0732f,0.1806f,-0.161f,0.9675f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
