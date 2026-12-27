# プレイヤーID割り当て
execute as @a unless score @s anpan715.global.player_id matches -2147483648..2147483647 \
    run function anpan715:global/player_id_assign