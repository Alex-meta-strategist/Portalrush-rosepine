# Dryade, animation « racines », pose 10
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.52647f,0.0485f],left_rotation:[0.4565f,0f,0f,0.8897f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
