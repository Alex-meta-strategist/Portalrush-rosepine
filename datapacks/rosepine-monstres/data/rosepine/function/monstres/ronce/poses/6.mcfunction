# Ronce, animation « death », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6132f,0.13327f,-0.4442f],left_rotation:[-0.6906f,0.0148f,-0.1588f,0.7054f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0749f,-0.12743f,-0.2159f],left_rotation:[-0.5659f,-0.0357f,0.5828f,0.5821f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
