# Minotaure, animation « cleave », pose 5
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5416f,-0.36816f,-0.754f],left_rotation:[-0.9502f,-0.0803f,-0.3004f,0.0213f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6142f,0.49854f,-0.8534f],left_rotation:[-0.8934f,0.0329f,-0.2953f,-0.3369f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3122f,0.45544f,-1.2946f],left_rotation:[-0.8692f,0.0522f,-0.2925f,-0.3952f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
