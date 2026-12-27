# Méduse, animation « idle », pose 32
scoreboard players set @s moteur.pose 132
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3824f,-0.10127f,0.3488f],left_rotation:[0.0763f,-0.0346f,0.2164f,0.9727f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
