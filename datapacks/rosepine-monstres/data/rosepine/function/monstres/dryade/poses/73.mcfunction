# Dryade, animation « racines », pose 11
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-0.94716f,0.2619f],left_rotation:[0.0533f,0f,0f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-1.66506f,0.2769f],left_rotation:[-0.041f,0f,0f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
