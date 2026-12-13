import { mkdir, readFile, writeFile } from 'node:fs/promises';

type Item = {
	id: string;
	recipe: Record<string, unknown>;
	texture: string;
	hitbox: [number, number];
	placement: string | string[];
};

async function main() {
	const items = await readItems();

	await mkdir('src/data/christmas-decorations/recipe', { recursive: true });
	await mkdir('src/data/christmas-decorations/function/spawn', {
		recursive: true,
	});

	await mkdir('src/data/christmas-decorations/loot_table', {
		recursive: true,
	});

	await Promise.all(
		items.flatMap((item) => [writeRecipe(item), writeLootTable(item)]),
	);
	await writeGiveAllRecipes(items);

	console.log(`Generated ${items.length} recipes and loot tables`);
}

async function readItems(): Promise<Item[]> {
	return JSON.parse(await readFile('scripts/items.json', 'utf-8'));
}

async function writeRecipe(item: Item) {
	const file = `src/data/christmas-decorations/recipe/${item.id}.json`;
	await writeFile(file, JSON.stringify(buildRecipe(item), null, '\t') + '\n');
}

async function writeLootTable(item: Item) {
	const file = `src/data/christmas-decorations/loot_table/${item.id}.json`;
	await writeFile(
		file,
		JSON.stringify(buildLootTable(item), null, '\t') + '\n',
	);
}

async function writeGiveAllRecipes(items: Item[]) {
	const file =
		'src/data/christmas-decorations/function/give_all_recipes.mcfunction';
	const lines = items.map(
		(item) => `recipe give @a christmas-decorations:${item.id}`,
	);
	await writeFile(file, lines.join('\n') + '\n');
}

function buildLootTable(item: Item) {
	const { id, components } = buildRecipe(item).result;
	return {
		type: 'minecraft:generic',
		pools: [
			{
				rolls: 1,
				entries: [
					{
						type: 'minecraft:item',
						name: id,
						modifier: [
							{
								type: 'minecraft:set_components',
								components,
							},
						],
					},
				],
			},
		],
	};
}

function buildRecipe(item: Item) {
	return {
		...item.recipe,
		result: {
			id: 'minecraft:debug_stick',
			count: 1,
			components: {
				'minecraft:item_model': 'player_head',
				'minecraft:item_name': formatName(item.id),
				'minecraft:profile': {
					properties: [{ name: 'textures', value: item.texture }],
				},
				'minecraft:custom_data': {
					'christmas-decorations': buildData(item),
				},
			},
		},
	};
}

function buildData(item: Item) {
	const [width, height] = item.hitbox;
	return {
		id: item.id,
		width,
		height,
		placement: [item.placement].flat().join('_or_'),
	};
}

function formatName(id: string) {
	return id
		.split('_')
		.map((word) => word[0].toUpperCase() + word.slice(1))
		.join(' ');
}

main();
