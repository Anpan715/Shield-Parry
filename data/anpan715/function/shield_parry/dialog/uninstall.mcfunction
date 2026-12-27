# -- アンインストール処理 --
# 進行中のパリィ処理を終了する
kill @e[tag=anpan715.shield_parry.resis_aec,type=area_effect_cloud]
advancement revoke @a only anpan715:shield_parry/parry_trigger
advancement revoke @a only anpan715:shield_parry/parry_success
execute as @a[tag=anpan715.shield_parry.parry] run attribute @s minecraft:knockback_resistance base reset
tag @a remove anpan715.shield_parry.parry
tag @a remove anpan715.shield_parry.success
title @a actionbar {"text":""}

# ストレージを削除する
data remove storage anpan715:shield_parry bars
data remove storage anpan715:shield_parry bars_parry
data remove storage anpan715:shield_parry bars_success
data remove storage anpan715:shield_parry bars_recharge
data remove storage anpan715:shield_parry args

# スコアボードを削除する
scoreboard objectives remove anpan715.shield_parry.install_message
scoreboard objectives remove anpan715.shield_parry.temp
scoreboard objectives remove anpan715.shield_parry.parry_time
scoreboard objectives remove anpan715.shield_parry.parry_window
scoreboard objectives remove anpan715.shield_parry.parry_success_cooldown
scoreboard objectives remove anpan715.shield_parry.parry_fail_cooldown
scoreboard objectives remove anpan715.shield_parry.parry_cooldown

tellraw @a {\
    "text":"アンインストールが完了しました。\nワールドから退出し、データパックファイルを削除してください。\n※ファイルを削除する前にワールドに入ると、再度スコアボードオブジェクトが作成されるため、必ずファイルを削除してからワールドに入ってください。",\
    "color":yellow\
}
