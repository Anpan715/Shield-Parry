# マクロをつけてパリィ開始処理呼び出し
execute store result storage anpan715:shield_parry args.parry_window int 1 \
    run scoreboard players get $anpan715.global.dummyplayer anpan715.shield_parry.parry_window

execute store result storage anpan715:shield_parry args.player_id int 1 \
    run scoreboard players get @s anpan715.global.player_id

function anpan715:shield_parry/parry/start with storage anpan715:shield_parry args

# リセット
# data remove storage anpan715:shield_parry args