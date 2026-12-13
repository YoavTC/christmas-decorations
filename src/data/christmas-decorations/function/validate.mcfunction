execute if predicate christmas-decorations:is_floor if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"floor"}}}}} run return 1
execute if predicate christmas-decorations:is_floor if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"floor_or_wall"}}}}} run return 1
execute if predicate christmas-decorations:is_wall if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"floor_or_wall"}}}}} run return 1
execute if predicate christmas-decorations:is_wall if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"wall"}}}}} run return 1
execute if predicate christmas-decorations:is_ceiling if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"ceiling"}}}}} run return 1

return fail