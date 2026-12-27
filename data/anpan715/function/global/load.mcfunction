# プレイヤー識別用スコア
scoreboard objectives add anpan715.global.player_id dummy
scoreboard objectives add anpan715.global.player_id_counter dummy
execute unless score $anpan715.global.dummyplayer anpan715.global.player_id_counter matches -2147483648..2147483647 \
    run scoreboard players set $anpan715.global.dummyplayer anpan715.global.player_id_counter 0