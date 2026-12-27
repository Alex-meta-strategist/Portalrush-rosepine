# Méduse, animation « regard », pose 31
scoreboard players set @s moteur.pose 182
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9826f,-1.14926f,0.8573f],left_rotation:[-0.2385f,-0.0369f,0.3523f,0.9042f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/regard_58
