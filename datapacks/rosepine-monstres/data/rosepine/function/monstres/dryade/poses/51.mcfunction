# Dryade, animation « idle », pose 3
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.5819f,-1.32338f,0.2109f],left_rotation:[-0.2213f,-0.0364f,0.1386f,0.9646f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
