# Méduse, animation « walk », pose 3
scoreboard players set @s moteur.pose 209
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.2097f,0.26171f,1.0684f],left_rotation:[0.0021f,0.0986f,0.001f,0.9951f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os37] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.8986f,-4.14719f,-3.0137f],left_rotation:[0f,-0.6793f,0f,0.7338f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
