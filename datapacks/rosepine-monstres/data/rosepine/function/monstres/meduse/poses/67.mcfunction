# Méduse, animation « death », pose 16
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3027f,-0.31782f,1.0222f],left_rotation:[0.2355f,-0.1951f,0.0098f,0.9521f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3273f,0.09938f,1.1627f],left_rotation:[-0.1422f,-0.1826f,-0.0635f,0.9708f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5415f,-0.55462f,0.9784f],left_rotation:[0.129f,-0.36f,0.192f,0.9038f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5568f,-0.85432f,1.3382f],left_rotation:[0.2802f,0.2359f,-0.5403f,0.7576f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0703f,-0.12112f,1.415f],left_rotation:[0.1839f,-0.1064f,-0.1412f,0.9669f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4276f,-0.40492f,1.0783f],left_rotation:[0.6191f,-0.2022f,0.2357f,0.7213f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.711f,-0.07892f,1.1544f],left_rotation:[0.1108f,-0.2802f,0.1251f,0.9453f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.554 ~ #minecraft:air run tp @s ~ ~-0.5 ~
