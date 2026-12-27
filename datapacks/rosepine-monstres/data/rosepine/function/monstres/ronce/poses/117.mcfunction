# Ronce, animation « walk », pose 8
scoreboard players set @s moteur.pose 118
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.2513f,-0.45921f,0.2519f],left_rotation:[0.5821f,-0.0182f,-0.0093f,0.8129f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.1826f,-1.36361f,0.8977f],left_rotation:[0.9405f,-0.1623f,-0.0074f,0.2985f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
