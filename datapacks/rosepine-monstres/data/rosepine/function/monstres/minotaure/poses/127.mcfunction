# Minotaure, animation « sonne », pose 15
scoreboard players set @s moteur.pose 128
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.2845f,-1.83841f,-0.0634f],left_rotation:[-0.056f,0.0072f,-0.2324f,0.971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5071f,-2.15071f,0.3603f],left_rotation:[0.031f,-0.0341f,-0.2406f,0.9695f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.1124f,-1.99841f,0.1178f],left_rotation:[-0.0365f,-0.1337f,0.1416f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3222f,-2.23381f,-0.001f],left_rotation:[-0.3407f,0.0152f,-0.042f,0.9391f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3736f,-2.88461f,-0.1144f],left_rotation:[0.001f,0.0005f,0.0007f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3729f,-2.88431f,0.2393f],left_rotation:[0.0006f,-0.0003f,-0.0029f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/minotaure/coup/sonne_28
