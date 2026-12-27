# Méduse, animation « idle », pose 24
scoreboard players set @s moteur.pose 124
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.3394f,0.46455f,-0.1754f],left_rotation:[-0.4431f,0.1714f,-0.1446f,0.868f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
