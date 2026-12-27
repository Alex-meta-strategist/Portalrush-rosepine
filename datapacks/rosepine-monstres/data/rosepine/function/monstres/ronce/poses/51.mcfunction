# Ronce, animation « idle », pose 14
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1336f,-0.35928f,0.9842f],left_rotation:[-0.0791f,0.0693f,0.1092f,0.9885f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.419f,-0.78988f,0.9856f],left_rotation:[0.0153f,-0.0996f,0.7623f,0.6393f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.2773f,-0.64248f,0.8749f],left_rotation:[-0.1141f,0.1907f,-0.6104f,0.7603f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
