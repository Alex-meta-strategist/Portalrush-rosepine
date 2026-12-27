# Minotaure, animation « idle », pose 13
scoreboard players set @s moteur.pose 102
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.8443f,-0.67667f,0.199f],left_rotation:[-0.0373f,-0.0233f,0.1027f,0.9937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
