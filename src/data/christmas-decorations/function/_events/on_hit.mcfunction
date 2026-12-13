advancement revoke @s only christmas-decorations:_events/on_hit

execute positioned as @s rotated as @s positioned ^ ^ ^2 as @n[type=interaction,tag=christmasdeco_interaction,nbt={attack:{}}] on vehicle run function christmas-decorations:remove with entity @s data.christmas-decorations