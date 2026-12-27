# Ronce, animation « walk », pose 17
scoreboard players set @s moteur.pose 127
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1042f,-0.61102f,0.306f],left_rotation:[0.0154f,-0.0684f,-0.0862f,0.9938f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.058f,-0.28632f,0.9133f],left_rotation:[-0.1148f,-0.0568f,-0.0942f,0.9873f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3534f,-0.57392f,0.8505f],left_rotation:[-0.1423f,-0.1474f,0.6276f,0.7511f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3571f,-0.69902f,0.9469f],left_rotation:[-0.037f,0.0763f,-0.7608f,0.6434f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
