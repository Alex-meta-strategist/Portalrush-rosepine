# Minotaure, animation « sonne », pose 20
scoreboard players set @s moteur.pose 133
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0016f,-0.91346f,0.0659f],left_rotation:[0.1301f,0.0401f,0.0138f,0.9906f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0415f,-1.21206f,0.8917f],left_rotation:[0.301f,-0.0205f,0.0598f,0.9515f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.8027f,-0.96466f,0.2133f],left_rotation:[0.0335f,0.0751f,-0.1474f,0.9857f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0849f,-2.22186f,0.8009f],left_rotation:[-0.1145f,0.1214f,-0.1483f,0.9748f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8595f,-0.82386f,0.0568f],left_rotation:[0.1701f,0.0293f,0.1965f,0.9652f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0318f,-2.46336f,-0.3757f],left_rotation:[0f,0f,0.0123f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/minotaure/coup/sonne_38
