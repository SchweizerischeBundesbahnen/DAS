// The integration/e2e test sources of each project, shared by the traceability
// ID scripts: where the tests live, which files count and how a test title is
// found in them. Keep this the single place that knows these paths, so the
// title check and the report link lookup can never disagree about which tests
// exist.

import {existsSync, readdirSync, statSync} from 'node:fs';
import {join, resolve} from 'node:path';

export const REPO_ROOT = resolve(import.meta.dirname, '..', '..');

export const ID_LENGTH = 20;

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
