advancement revoke @s only christmas-decorations:_events/on_place

tag @s add christmas-decorations_placer
execute positioned as @s rotated as @s anchored eyes positioned ^ ^ ^2 as @n[type=item_frame,nbt={Item:{id:"minecraft:debug_stick",components:{"minecraft:custom_data":{christmas-decorations:{}}}}}] positioned as @s run function christmas-decorations:process