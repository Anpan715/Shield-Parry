# 成功時は黄色、失敗時は薄めの灰色で表示する
execute if entity @s[tag=anpan715.shield_parry.success] \
    run data modify storage anpan715:shield_parry args.mode set value "success"
execute unless entity @s[tag=anpan715.shield_parry.success] \
    run data modify storage anpan715:shield_parry args.mode set value "recharge"

# 成功時は成功時クールダウンを最大値として使う
execute if entity @s[tag=anpan715.shield_parry.success] \
    run scoreboard players operation $anpan715.global.dummyplayer anpan715.shield_parry.temp = $anpan715.global.dummyplayer anpan715.shield_parry.parry_success_cooldown

# 失敗時は、パリィ猶予中に進んだ分を除いた残りを最大値として使う
# これにより、猶予終了直後にバーが跳ね上がらず、空の状態から増えていく
execute unless entity @s[tag=anpan715.shield_parry.success] \
    run scoreboard players operation $anpan715.global.dummyplayer anpan715.shield_parry.temp = $anpan715.global.dummyplayer anpan715.shield_parry.parry_fail_cooldown
execute unless entity @s[tag=anpan715.shield_parry.success] \
    run scoreboard players operation $anpan715.global.dummyplayer anpan715.shield_parry.temp -= $anpan715.global.dummyplayer anpan715.shield_parry.parry_window

# 最大値が0以下なら、すでに回復済みとして満タン表示する
execute if score $anpan715.global.dummyplayer anpan715.shield_parry.temp matches ..0 \
    run scoreboard players set @s anpan715.shield_parry.temp 17
execute if score $anpan715.global.dummyplayer anpan715.shield_parry.temp matches ..0 \
    run return run function anpan715:shield_parry/indicator/show

# 経過時間を0～17本のバーに変換する
scoreboard players operation @s anpan715.shield_parry.temp = $anpan715.global.dummyplayer anpan715.shield_parry.temp
scoreboard players operation @s anpan715.shield_parry.temp -= @s anpan715.shield_parry.parry_cooldown

scoreboard players set $17 anpan715.shield_parry.temp 17
scoreboard players operation @s anpan715.shield_parry.temp *= $17 anpan715.shield_parry.temp
scoreboard players operation @s anpan715.shield_parry.temp /= $anpan715.global.dummyplayer anpan715.shield_parry.temp

function anpan715:shield_parry/indicator/show
