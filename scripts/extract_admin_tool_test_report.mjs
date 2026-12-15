#!/usr/bin/env node
/**
 * Extract test results from Playwright JSON report.
 *
 * Every tagged test ("|tests:" in its name) is reported with its status and a
 * GitHub permalink to the line declaring it.
 */
import {readFileSync, writeFileSync} from 'node:fs';
import {createTestLinker, getGitSha} from './lib/test_links.mjs';

const INPUT_FILE = process.argv[2] || 'das_admin_tool/e2e/test-results/test-results.json';
const OUTPUT_FILE = process.argv[3] || 'das_admin_tool/e2e/test-results/test-report.json';

const sha = getGitSha();
const linkFor = createTestLinker('admin', {sha});

function extractFromSuite(suite, testcases) {
    for (const spec of suite.specs ?? []) {
        const name = spec.title;
        if (!name.includes('|tests:')) continue;
        const status = spec.ok ? 'passed' : 'failed';
        testcases.push({name, status, link: linkFor(name)});
    }
    for (const child of suite.suites ?? []) {
        extractFromSuite(child, testcases);
    }
}

const report = JSON.parse(readFileSync(INPUT_FILE, 'utf8'));
const testcases = [];

for (const suite of report.suites ?? []) {
    extractFromSuite(suite, testcases);
}

const output = {
    id: sha,
    data: [
        {
            testcases,
        },
    ],
};

writeFileSync(OUTPUT_FILE, JSON.stringify(output, null, 2));
console.log(`Extracted ${testcases.length} tests -> ${OUTPUT_FILE}`);
