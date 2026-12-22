# プレイヤーとして実行
execute as @a at @s run function anpan715:shield_parry/tick/player

# -- タイマー --
# パリィ猶予タイマー
scoreboard players add @a[scores={anpan715.shield_parry.parry_time=1..}] anpan715.shield_parry.parry_time 1

# パリィクールダウンタイマー
scoreboard players remove @a[scores={anpan715.shield_parry.parry_cooldown=1..}] anpan715.shield_parry.parry_cooldown 1