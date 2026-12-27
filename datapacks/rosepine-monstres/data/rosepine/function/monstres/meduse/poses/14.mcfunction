# Méduse, animation « appel », pose 14
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8294f,-1.81755f,1.7045f],left_rotation:[-0.3366f,0.4503f,-0.4358f,0.7028f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
