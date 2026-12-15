// Resolve a test's traceability ID to a GitHub permalink of the line that
// declares it, for the JSON test reports read by the Polarion import.
//
// The test sources of one target (see test_targets.mjs) are scanned once into an
// in-memory map from ID to file and line. A tagged test whose ID is not found
// exactly once is an error: CI guarantees every integration/e2e test carries an
// ID, so a miss means the report and the sources are out of sync.

import {readFileSync} from 'node:fs';
import {execSync} from 'node:child_process';
import {relative, sep} from 'node:path';
import {collectFiles, ID_LENGTH, REPO_ROOT, TARGETS, testIdOf} from './test_targets.mjs';

const DEFAULT_REPO_URL = 'https://github.com/SchweizerischeBundesbahnen/DAS';

// "|<ID>" as a pipe-separated segment of a test title: a pipe, exactly ID_LENGTH
// alphanumerics, and no further alphanumeric right after it.
const ID_IN_SOURCE_RE = new RegExp(`\\|([A-Za-z0-9]{${ID_LENGTH}})(?![A-Za-z0-9])`, 'g');

/** The commit the report describes and the links point at. Throws outside a git checkout. */
export function getGitSha() {
    try {
        return execSync('git rev-parse HEAD', {encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore']}).trim();
    } catch {
        throw new Error('Cannot determine the git commit (git rev-parse HEAD failed); the report needs it for its links.');
    }
}

/** The repository URL the links point at: the GitHub Actions repository, or the DAS repository as fallback. */
export function getRepoUrl() {
    const {GITHUB_SERVER_URL, GITHUB_REPOSITORY} = process.env;
    if (GITHUB_SERVER_URL && GITHUB_REPOSITORY) {
        return `${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}`;
    }
    return DEFAULT_REPO_URL;
}

function targetOf(targetName) {
    const target = TARGETS[targetName];
    if (!target) {
        throw new Error(`Unknown target "${targetName}". Valid targets: ${Object.keys(TARGETS).join(', ')}.`);
    }
    return target;
}

/** Scan a target's test sources once. Returns Map<id, Array<{file, line}>> with repo-relative files. */
export function scanTestLocations(targetName) {
    const target = targetOf(targetName);
    const locations = new Map();
    for (const file of collectFiles(target.dir, target.nameFilter)) {
        const relativeFile = relative(REPO_ROOT, file).split(sep).join('/');
        readFileSync(file, 'utf8').split('\n').forEach((text, index) => {
            for (const match of text.matchAll(ID_IN_SOURCE_RE)) {
                const id = match[1];
                if (!locations.has(id)) locations.set(id, []);
                locations.get(id).push({file: relativeFile, line: index + 1});
            }
        });
    }
    return locations;
}

/**
 * Build a function that maps a tagged test title to the GitHub permalink of its
 * declaration at the given commit. It throws when the title has no ID or the ID
 * is not found exactly once in the target's sources.
 */
export function createTestLinker(targetName, {sha = getGitSha()} = {}) {
    const {label} = targetOf(targetName);
    const locations = scanTestLocations(targetName);
    const repoUrl = getRepoUrl();
    return function linkFor(title) {
        const id = testIdOf(title);
        if (id === null) {
            throw new Error(`Test "${title}" carries no traceability ID.`);
        }
        const found = locations.get(id) ?? [];
        if (found.length !== 1) {
            const where = found.map(({file, line}) => `${file}:${line}`).join(', ');
            throw new Error(
                `Traceability ID ${id} of test "${title}" found ${found.length} time(s) in ` +
                    `${label} sources${where ? ` (${where})` : ''}; expected exactly one.`,
            );
        }
        const {file, line} = found[0];
        return `${repoUrl}/blob/${sha}/${file}#L${line}`;
    };
}
