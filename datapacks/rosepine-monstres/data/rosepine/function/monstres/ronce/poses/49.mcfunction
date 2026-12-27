# Ronce, animation « idle », pose 12
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.143f,-0.6263f,0.3571f],left_rotation:[0.0629f,0.0805f,0.0986f,0.9899f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
