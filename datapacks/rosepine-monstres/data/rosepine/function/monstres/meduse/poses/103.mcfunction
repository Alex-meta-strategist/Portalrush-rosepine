# Méduse, animation « idle », pose 4
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.4178f,-0.11325f,0.2776f],left_rotation:[0.073f,-0.0345f,-0.3238f,0.9427f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.5575f,-0.36115f,-0.0811f],left_rotation:[-0.0884f,0.0911f,-0.7226f,0.6795f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1763f,0.52125f,-0.0978f],left_rotation:[-0.3866f,-0.157f,0.0203f,0.9086f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.4539f,-0.27555f,-0.7419f],left_rotation:[-0.9062f,0.1889f,-0.1681f,0.3388f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
