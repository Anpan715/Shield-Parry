# 残り猶予時間を0～17本のバーに変換する
scoreboard players operation $anpan715.global.dummyplayer anpan715.shield_parry.temp = $anpan715.global.dummyplayer anpan715.shield_parry.parry_window

scoreboard players operation @s anpan715.shield_parry.temp = $anpan715.global.dummyplayer anpan715.shield_parry.temp
scoreboard players operation @s anpan715.shield_parry.temp -= @s anpan715.shield_parry.parry_time
scoreboard players add @s anpan715.shield_parry.temp 1

scoreboard players set $17 anpan715.shield_parry.temp 17
scoreboard players operation @s anpan715.shield_parry.temp *= $17 anpan715.shield_parry.temp

# 切り上げて、猶予が残っている間は最低1本表示する
scoreboard players operation @s anpan715.shield_parry.temp += $anpan715.global.dummyplayer anpan715.shield_parry.temp
scoreboard players remove @s anpan715.shield_parry.temp 1
scoreboard players operation @s anpan715.shield_parry.temp /= $anpan715.global.dummyplayer anpan715.shield_parry.temp

data modify storage anpan715:shield_parry args.mode set value "parry"
function anpan715:shield_parry/indicator/show
