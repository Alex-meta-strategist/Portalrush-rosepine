# Dryade, animation « idle », pose 13
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0216f,-1.14748f,-0.2773f],left_rotation:[0.0332f,-0.0562f,-0.0105f,0.9978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
