# Ronce, animation « idle », pose 11
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[1.2381f,-1.20671f,0.8363f],left_rotation:[0.907f,-0.1442f,-0.0582f,0.3914f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
