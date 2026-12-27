# Méduse, animation « death », pose 4
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2442f,0.26406f,-0.8715f],left_rotation:[-0.2591f,-0.2693f,-0.0298f,0.9271f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3559f,0.60916f,-1.1225f],left_rotation:[-0.5886f,-0.2002f,-0.1247f,0.7733f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2034f,0.35616f,-1.2278f],left_rotation:[-0.6854f,-0.2242f,0.1256f,0.6813f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.806f,0.36006f,-1.1496f],left_rotation:[-0.6915f,-0.1273f,-0.3061f,0.6418f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1578f,-0.28834f,-1.0817f],left_rotation:[-0.4711f,0.0007f,0.5624f,0.6796f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4251f,-0.37864f,-1.373f],left_rotation:[-0.7521f,-0.1703f,0.4974f,0.3974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.614f,-0.82434f,0.8463f],left_rotation:[-0.4487f,-0.1854f,0.4181f,0.7678f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.554 ~ #minecraft:air run tp @s ~ ~-0.5 ~
