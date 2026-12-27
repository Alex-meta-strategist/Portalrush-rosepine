# Dryade, animation « seve », pose 16
scoreboard players set @s moteur.pose 105
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0043f,-0.78534f,0.0141f],left_rotation:[0.0175f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0005f,-0.43884f,-0.2562f],left_rotation:[-0.0069f,0f,0.0007f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4201f,-0.77394f,0.0834f],left_rotation:[-0.097f,-0.02f,-0.1264f,0.987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6538f,-1.34194f,0.5018f],left_rotation:[-0.3733f,0.0201f,-0.123f,0.9193f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4291f,-0.77744f,0.0743f],left_rotation:[-0.0624f,0.0133f,0.1523f,0.9863f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7088f,-1.41084f,0.4336f],left_rotation:[-0.2763f,-0.0215f,0.1495f,0.9491f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
