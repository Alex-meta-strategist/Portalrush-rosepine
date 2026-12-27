# Dryade, animation « seve », pose 8
scoreboard players set @s moteur.pose 97
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.11432f,-0.4022f],left_rotation:[-0.3319f,0f,0f,0.9433f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0012f,-0.59542f,-0.4151f],left_rotation:[-0.3295f,0.0001f,-0.0014f,0.9441f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2325f,-0.39902f,-0.083f],left_rotation:[-0.9054f,0.3531f,-0.1754f,0.1574f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1507f,0.07508f,0.1176f],left_rotation:[-0.9138f,0.3715f,-0.1407f,0.0848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2325f,-0.39902f,-0.083f],left_rotation:[-0.9054f,-0.3531f,0.1754f,0.1574f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1507f,0.07508f,0.1176f],left_rotation:[-0.9138f,-0.3715f,0.1407f,0.0848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/dryade/coup/seve_14
