# Minotaure, animation « walk », pose 11
scoreboard players set @s moteur.pose 167
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0308f,-0.73932f,1.1368f],left_rotation:[0.0605f,0.0021f,-0.0024f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.8988f,-1.68292f,1.3422f],left_rotation:[-0.2961f,0.0529f,-0.0639f,0.9515f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2993f,-2.37392f,0.2569f],left_rotation:[0.4373f,0.0081f,0.0318f,0.8987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
