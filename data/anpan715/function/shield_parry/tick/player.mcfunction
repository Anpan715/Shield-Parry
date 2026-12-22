# -- スコア初期化 --
execute unless score @s anpan715.shield_parry.parry_cooldown matches -2147483648..2147483647 \
    run scoreboard players set @s anpan715.shield_parry.parry_cooldown 0

# -- パリィ --
# パリィ猶予タイマーがパリィ猶予時間を超えた場合、パリィ猶予タイマーを0にする
execute if score @s anpan715.shield_parry.parry_time = $anpan715.global.dummyplayer anpan715.shield_parry.parry_window \
    run scoreboard players set @s anpan715.shield_parry.parry_time 0

# パリィ猶予タイマーが1以上の場合、パリィ処理を開始する
execute if score @s anpan715.shield_parry.parry_time matches 1.. \
    run function anpan715:shield_parry/parry/start

# パリィ猶予タイマーが1以下の場合、パリィ処理を終了する
execute if score @s anpan715.shield_parry.parry_time matches ..0 \
    run function anpan715:shield_parry/parry/end