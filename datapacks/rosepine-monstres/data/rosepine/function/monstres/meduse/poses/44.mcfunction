# Méduse, animation « aveuglee », pose 23
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0566f,-0.42325f,1.6983f],left_rotation:[0.1135f,-0.0474f,-0.1f,0.9873f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7102f,-0.42815f,0.6651f],left_rotation:[-0.3533f,0.5068f,-0.2981f,0.7277f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8419f,-1.03475f,0.6945f],left_rotation:[-0.9414f,0.2223f,0.2033f,-0.1514f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
