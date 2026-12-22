# -- パリィ終了処理 --
effect clear @s[tag=anpan715.shield_parry.parry] minecraft:resistance
attribute @s[tag=anpan715.shield_parry.parry] minecraft:knockback_resistance base reset

advancement revoke @s only anpan715:shield_parry/parry_trigger
tag @s remove anpan715.shield_parry.parry