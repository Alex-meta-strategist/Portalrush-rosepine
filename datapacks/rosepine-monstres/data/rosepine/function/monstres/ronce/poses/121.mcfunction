# Ronce, animation « walk », pose 12
scoreboard players set @s moteur.pose 122
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1644f,-0.56957f,0.0476f],left_rotation:[0.002f,0.0389f,0.0379f,0.9985f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1628f,-0.25397f,0.652f],left_rotation:[-0.1019f,0.0351f,0.0415f,0.9933f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4699f,-0.61367f,0.6765f],left_rotation:[-0.0405f,-0.0483f,0.732f,0.6784f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.112f,-0.92287f,0.6489f],left_rotation:[0.0423f,-0.1039f,0.9931f,-0.034f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1978f,-0.56417f,0.6241f],left_rotation:[-0.103f,0.1005f,-0.6725f,0.7259f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0511f,-1.34517f,1.0625f],left_rotation:[0.9118f,-0.1033f,0.0837f,0.3884f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
