# Minotaure, animation « idle », pose 14
scoreboard players set @s moteur.pose 103
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.9089f,-1.76396f,1.1686f],left_rotation:[-0.2564f,0.0328f,-0.0723f,0.9633f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
