# Méduse, animation « aveuglee », pose 12
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.073f,-1.24336f,2.0806f],left_rotation:[0.5375f,0.0434f,-0.0132f,0.8421f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.9349f,-1.34546f,1.0011f],left_rotation:[-0.9464f,0.2865f,0.1435f,-0.0411f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.0256f,-1.26246f,1.1037f],left_rotation:[-0.8549f,0.3203f,-0.0077f,0.408f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
