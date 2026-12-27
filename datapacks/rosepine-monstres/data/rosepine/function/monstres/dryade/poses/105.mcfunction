# Dryade, animation « seve », pose 17
scoreboard players set @s moteur.pose 106
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.07613f,0.0566f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3884f,-0.74373f,0.0481f],left_rotation:[-0.0692f,0.0127f,-0.1212f,0.9901f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.5296f,-1.24933f,0.3333f],left_rotation:[-0.3557f,0.0476f,-0.1122f,0.9266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3951f,-0.74343f,0.0351f],left_rotation:[-0.0346f,-0.0097f,0.1388f,0.9897f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.5675f,-1.28943f,0.2402f],left_rotation:[-0.2563f,-0.0407f,0.1331f,0.9565f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
