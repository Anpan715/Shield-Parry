# -- アンインストール処理 -- 
scoreboard objectives remove anpan715.shield_parry.install_massage

scoreboard objectives remove anpan715.shield_parry.parry_fail_cooldown
scoreboard objectives remove anpan715.shield_parry.parry_success_cooldown
scoreboard objectives remove anpan715.shield_parry.parry_cooldown

scoreboard objectives remove anpan715.shield_parry.parry_time

scoreboard objectives remove anpan715.shield_parry.parry_window

tag @a remove anpan715.shield_parry.parry
execute as @a run attribute @s minecraft:knockback_resistance base reset

tellraw @a {\
    "text":"アンインストールが完了しました。\nワールドから退出し、データパックファイルを削除してください。\n※ファイルを削除する前にワールドに入ると、再度スコアボードオブジェクトが作成されるため、必ずファイルを削除してからワールドに入ってください。",\
    "color":yellow\
}