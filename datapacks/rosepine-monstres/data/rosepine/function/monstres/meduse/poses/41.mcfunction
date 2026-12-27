# Méduse, animation « aveuglee », pose 20
scoreboard players set @s moteur.pose 42
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0556f,-1.74018f,0.2629f],left_rotation:[0.2162f,0.0521f,0.0249f,0.9746f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3823f,-0.56078f,1.5736f],left_rotation:[0.1823f,0.1802f,-0.0854f,0.9628f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8688f,-0.50208f,0.6893f],left_rotation:[-0.2385f,-0.6525f,0.2057f,0.6892f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1972f,-0.16458f,0.4049f],left_rotation:[-0.6598f,0.4355f,0.0818f,0.6069f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2925f,-0.19898f,0.307f],left_rotation:[-0.6578f,-0.5025f,-0.0899f,0.5538f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.9494f,-1.15148f,0.8443f],left_rotation:[-0.9379f,-0.2974f,-0.1318f,-0.1201f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os25] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.5581f,-1.41248f,0.5481f],left_rotation:[-0.7256f,0.2991f,-0.0328f,0.6189f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/aveuglee_40
