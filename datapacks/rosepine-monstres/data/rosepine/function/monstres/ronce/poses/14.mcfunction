# Ronce, animation « death », pose 14
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1354f,-1.79095f,1.7337f],left_rotation:[0.4104f,-0.0685f,-0.1667f,0.8939f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0109f,-2.08965f,2.275f],left_rotation:[0.4743f,-0.0795f,-0.1611f,0.8618f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.2375f,-2.13785f,2.1102f],left_rotation:[0.2975f,-0.2977f,0.5333f,0.7338f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0883f,-2.32925f,1.9426f],left_rotation:[0.0565f,0.3433f,-0.922f,-0.1701f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.157f,-2.29025f,2.1034f],left_rotation:[0.3773f,0.1845f,-0.7623f,0.4925f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
