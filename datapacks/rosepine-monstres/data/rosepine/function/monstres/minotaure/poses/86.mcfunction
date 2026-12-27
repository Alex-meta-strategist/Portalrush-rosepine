# Minotaure, animation « death », pose 21
scoreboard players set @s moteur.pose 87
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2949f,-2.50023f,2.6361f],left_rotation:[-0.6791f,0.2032f,0.0759f,0.7013f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0286f,-2.43163f,3.3612f],left_rotation:[-0.1203f,0.208f,-0.0616f,0.9688f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3531f,-2.73633f,-0.4828f],left_rotation:[0.8529f,-0.0325f,-0.0399f,0.5195f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.35f,-2.70883f,-0.7464f],left_rotation:[0.6428f,0f,0f,0.766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3336f,-2.75223f,-0.4819f],left_rotation:[0.8743f,-0.0427f,-0.0013f,0.4835f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.309 ~ #minecraft:air run tp @s ~ ~-0.5 ~
