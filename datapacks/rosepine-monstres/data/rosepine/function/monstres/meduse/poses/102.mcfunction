# Méduse, animation « idle », pose 3
scoreboard players set @s moteur.pose 103
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.5954f,0.15004f,0.6226f],left_rotation:[-0.067f,-0.1267f,-0.4f,0.9052f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.9359f,-0.33086f,-0.0996f],left_rotation:[-0.3294f,0.3877f,-0.59f,0.627f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
