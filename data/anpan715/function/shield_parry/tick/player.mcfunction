# -- スコア初期化 --
execute unless score @s anpan715.shield_parry.parry_cooldown matches -2147483648..2147483647 \
    run scoreboard players set @s anpan715.shield_parry.parry_cooldown 0

# -- パリィ --
# パリィ猶予タイマーがパリィ猶予時間を超えた場合、パリィ猶予タイマーを0にする
execute if score @s anpan715.shield_parry.parry_time = $anpan715.global.dummyplayer anpan715.shield_parry.parry_window \
    run scoreboard players set @s anpan715.shield_parry.parry_time 0

# パリィ猶予タイマーが1以下の場合、パリィ処理を終了する
execute if score @s anpan715.shield_parry.parry_time matches ..0 \
    run function anpan715:shield_parry/parry/end

#　自分用AECを自分にTP
execute at @s as @e[tag=anpan715.shield_parry.resis_aec,type=area_effect_cloud] \
    if score @s anpan715.global.player_id = @p anpan715.global.player_id \
        run tp @s ~ ~ ~

# クールタイムインジケータ
function anpan715:shield_parry/indicator/main