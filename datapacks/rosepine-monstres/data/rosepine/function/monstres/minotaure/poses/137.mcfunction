# Minotaure, animation « sonne », pose 25
scoreboard players set @s moteur.pose 138
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-2.33081f,0.4877f],left_rotation:[-0.1546f,0f,0f,0.988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
