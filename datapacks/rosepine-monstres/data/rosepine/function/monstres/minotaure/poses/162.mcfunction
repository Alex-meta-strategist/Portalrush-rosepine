# Minotaure, animation « walk », pose 7
scoreboard players set @s moteur.pose 163
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3233f,-2.09766f,0.1928f],left_rotation:[-0.3737f,0.0266f,0.0154f,0.927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2992f,-2.47386f,0.4833f],left_rotation:[0.0778f,0.0275f,-0.0306f,0.9961f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.3216f,-2.61836f,-0.2388f],left_rotation:[0.5919f,0.0413f,0.0089f,0.8049f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3156f,-2.85956f,-0.3044f],left_rotation:[0.0427f,0.0003f,0.0016f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0097f,-2.39016f,0.6272f],left_rotation:[-0.2821f,0.0316f,0.0024f,0.9589f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
