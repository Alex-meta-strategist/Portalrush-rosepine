# Ronce, animation « idle », pose 4
scoreboard players set @s moteur.pose 42
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.1005f,-0.25958f,0.7036f],left_rotation:[-0.0987f,-0.0172f,-0.0141f,0.9949f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.2428f,-0.58638f,0.6887f],left_rotation:[-0.0838f,-0.0883f,0.6928f,0.7108f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.0839f,-0.93158f,0.6984f],left_rotation:[-0.0195f,-0.1105f,0.9936f,0.0105f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.2765f,-0.98568f,0.2913f],left_rotation:[0.4623f,0.0769f,0.1524f,0.8701f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.3348f,-0.81158f,0.9036f],left_rotation:[0.7059f,0.1141f,0.154f,0.6819f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.3511f,-0.54998f,0.3471f],left_rotation:[0.6138f,-0.0395f,-0.2015f,0.7623f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
