// The integration/e2e test sources of each project and the shape of their
// traceability IDs, shared by the ID scripts: where the tests live, which files
// count, how a test title is found in them and how an ID is recognised. Keep
// this the single place that knows these things, so the title check and the
// report link lookup can never disagree about which tests exist.

import {existsSync, readdirSync, statSync} from 'node:fs';
import {join, resolve} from 'node:path';

export const REPO_ROOT = resolve(import.meta.dirname, '..', '..');

export const ID_LENGTH = 20;

const ID_SEGMENT_RE = new RegExp(`^[A-Za-z0-9]{${ID_LENGTH}}$`);

/** The traceability ID carried by a test title as a pipe-separated segment, or null when it has none. */
export function testIdOf(title) {
    return title.split('|').map((part) => part.trim()).find((part) => ID_SEGMENT_RE.test(part)) ?? null;
}

export const TARGETS = {
    client: {
        label: 'das_client',
        dir: join(REPO_ROOT, 'das_client', 'app', 'integration_test', 'test'),
        nameFilter: (name) => name.endsWith('.dart'),
        // testWidgets('desc') / testWidgets("desc"), possibly wrapped onto the next line.
        titleRe: /(testWidgets\(\s*)(['"])((?:(?!\2).)*)\2/gs,
    },
    backend: {
        label: 'das_backend',
        dir: join(REPO_ROOT, 'das_backend', 'src', 'test'),
        nameFilter: (name) => name.endsWith('IntegrationTest.java') || name.endsWith('ControllerTest.java'),
        // @DisplayName("desc")
        titleRe: /(@DisplayName\(\s*)(")((?:(?!\2).)*)\2/g,
    },
    admin: {
        label: 'das_admin_tool',
        dir: join(REPO_ROOT, 'das_admin_tool', 'e2e', 'tests'),
        nameFilter: (name) => name.endsWith('.spec.ts'),
        // test('desc'), including test.only/skip/fixme variants; skips test.describe blocks.
        titleRe: /(\btest(?:\.(?:only|skip|fixme))?\(\s*)(['"`])((?:(?!\2).)*)\2/gs,
    },
};

export function collectFiles(dir, nameFilter) {
    if (!existsSync(dir)) return [];
    const files = [];
    for (const name of readdirSync(dir)) {
        const full = join(dir, name);
        if (statSync(full).isDirectory()) {
            files.push(...collectFiles(full, nameFilter));
        } else if (nameFilter(name)) {
            files.push(full);
        }
    }
    return files.sort();
}
