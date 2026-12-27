# Dryade, animation « idle », pose 10
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.0302f,-0.45981f,-0.2519f],left_rotation:[0.0174f,-0.0561f,-0.004f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
