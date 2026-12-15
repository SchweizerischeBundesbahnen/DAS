#!/usr/bin/env node
/**
 * Extract test results from Surefire XML reports.
 *
 * Every tagged test ("|tests:" in its name) is reported with its status and a
 * GitHub permalink to the line declaring it.
 */
import {readdirSync, readFileSync, writeFileSync} from 'node:fs';
import {join} from 'node:path';
import {createTestLinker, getGitSha} from './lib/test_links.mjs';

const SUREFIRE_DIR = process.argv[2] || 'das_backend/target/surefire-reports';
const OUTPUT_FILE = process.argv[3] || 'das_backend/target/test-report.json';

const sha = getGitSha();
const linkFor = createTestLinker('backend', {sha});

const testcases = [];
const files = readdirSync(SUREFIRE_DIR).filter(f => f.startsWith('TEST-') && f.endsWith('.xml'));

for (const file of files.sort()) {
    const xml = readFileSync(join(SUREFIRE_DIR, file), 'utf8');

    // Match self-closing testcases: <testcase name="..." ... />
    const selfClosingRegex = /<testcase\s+([^>]*?)\/>/g;
    let match;
    while ((match = selfClosingRegex.exec(xml)) !== null) {
        const attrs = match[1];
        const nameMatch = attrs.match(/name="([^"]*)"/);
        if (!nameMatch) continue;
        const name = nameMatch[1];
        if (!name.includes('|tests:')) continue;
        testcases.push({name, status: 'passed', link: linkFor(name)});
    }

    // Match testcases with body: <testcase name="..." ...>...</testcase>
    // The opening tag must not end in "/", or a preceding self-closing testcase
    // would swallow the next one as its body.
    const withBodyRegex = /<testcase\s+([^>]*?)(?<!\/)>([\s\S]*?)<\/testcase>/g;
    while ((match = withBodyRegex.exec(xml)) !== null) {
        const attrs = match[1];
        const body = match[2];
        const nameMatch = attrs.match(/name="([^"]*)"/);
        if (!nameMatch) continue;
        const name = nameMatch[1];
        if (!name.includes('|tests:')) continue;

        const hasFailure = /<failure[\s>]/.test(body) || /<error[\s>]/.test(body);
        const status = hasFailure ? 'failed' : 'passed';

        testcases.push({name, status, link: linkFor(name)});
    }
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
