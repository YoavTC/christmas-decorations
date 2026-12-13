import * as fs from 'node:fs';
import * as path from 'node:path';

const spawnFilesPath = `./src/data/christmas-decorations/function/spawn/`;

for (const file of fs.readdirSync(spawnFilesPath, {
	recursive: true,
	encoding: 'utf-8',
})) {
	if (!file.endsWith('.mcfunction')) continue;

	const filePath = path.join(spawnFilesPath, file);
	const content = fs.readFileSync(filePath, 'utf-8');
	const summonRegex = /^(summon \S+ ~ ~ ~ \{)((?:Tags:\[[^\]]*\],?)*)(\}?)/;

	if (!summonRegex.test(content)) {
		console.warn(`Skipped: ${filePath}`);
		continue;
	}

	const updatedContent = content.replace(
		summonRegex,
		(_, start, oldTags, end) => {
			const tags = new Set([
				'christmasdeco_parent',
				'christmasdeco_parent_unset',
			]);
			for (const [, list] of oldTags.matchAll(/\[([^\]]*)\]/g)) {
				list.split(',')
					.filter(Boolean)
					.forEach((tag: string) =>
						tags.add(tag.replace(/["' ]/g, '')),
					);
			}
			return `${start}Tags:[${[...tags]}]${end || ','}`;
		},
	);

	if (updatedContent !== content) fs.writeFileSync(filePath, updatedContent);
}
