execute unless function christmas-decorations:validate run return fail

# Summon origin
summon interaction ~ ~ ~ {Tags:["christmasdeco_origin","christmasdeco_origin_unset"],width:0,height:0}
data modify entity @n[type=interaction,tag=christmasdeco_origin_unset] data.christmas-decorations.id set from entity @s Item.components."minecraft:custom_data".christmas-decorations.id

# Summon interaction
summon interaction ~ ~ ~ {Tags:["christmasdeco_interaction","christmasdeco_interaction_unset"]}
data modify entity @n[type=interaction,tag=christmasdeco_interaction_unset] width set from entity @s Item.components."minecraft:custom_data".christmas-decorations.width
data modify entity @n[type=interaction,tag=christmasdeco_interaction_unset] height set from entity @s Item.components."minecraft:custom_data".christmas-decorations.height

# Summon model
execute if predicate christmas-decorations:is_floor if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"floor"}}}}} run function christmas-decorations:spawn_floor with entity @s Item.components.minecraft:custom_data.christmas-decorations
execute if predicate christmas-decorations:is_floor if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"floor_or_wall"}}}}} run function christmas-decorations:spawn_floor with entity @s Item.components.minecraft:custom_data.christmas-decorations
execute if predicate christmas-decorations:is_wall if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"floor_or_wall"}}}}} run function christmas-decorations:spawn_wall with entity @s Item.components.minecraft:custom_data.christmas-decorations
execute if predicate christmas-decorations:is_wall if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"wall"}}}}} run function christmas-decorations:spawn_wall with entity @s Item.components.minecraft:custom_data.christmas-decorations
execute if predicate christmas-decorations:is_ceiling if data entity @s {Item:{components:{"minecraft:custom_data":{christmas-decorations:{placement:"ceiling"}}}}} run function christmas-decorations:spawn_ceiling with entity @s Item.components.minecraft:custom_data.christmas-decorations

# Rotate
# If wall, rotate as item frame, if ceiling/floor, rotate towards player
execute if predicate christmas-decorations:is_wall positioned as @s rotated as @s as @n[tag=christmasdeco_parent_unset] run function christmas-decorations:rotate
execute unless predicate christmas-decorations:is_wall positioned as @s rotated as @p as @n[tag=christmasdeco_parent_unset] run function christmas-decorations:rotate

# Bind to origin
ride @n[tag=christmasdeco_parent_unset] mount @n[type=interaction,tag=christmasdeco_origin_unset]
ride @n[tag=christmasdeco_interaction_unset] mount @n[type=interaction,tag=christmasdeco_origin_unset]
data merge entity @n[type=interaction,tag=christmasdeco_interaction_unset] {Tags:[christmasdeco_interaction]}
data merge entity @n[type=interaction,tag=christmasdeco_parent_unset] {Tags:[christmasdeco_parent]}
data merge entity @n[type=interaction,tag=christmasdeco_origin] {Tags:[christmasdeco_origin]}

kill @s