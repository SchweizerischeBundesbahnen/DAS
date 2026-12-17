#!/usr/bin/env node
/**
 * Add a GitHub source link to every tagged testcase of a Browserstack test report.
 *
 * The report is rewritten in place. Only testcases whose name carries a
 * "|tests:" tag are linked; all other testcases are left untouched. On iOS the
 * readable test names must already be restored (see
 * das_client/app/scripts/rewrite_ios_test_report_names.mjs) before this runs.
 *
 * Usage:
 *   node scripts/add_browserstack_test_report_links.mjs <reportPath>
 */
import {readFileSync, writeFileSync} from 'node:fs';
import {basename} from 'node:path';
import {createTestLinker} from './lib/test_links.mjs';

const reportPath = process.argv[2];
if (!reportPath) {
    throw new Error('Usage: node scripts/add_browserstack_test_report_links.mjs <reportPath>');
}

const report = JSON.parse(readFileSync(reportPath, 'utf8'));
const linkFor = createTestLinker('client');

let linked = 0;
let skipped = 0;

for (const sessionEntry of report.sessions ?? []) {
    for (const testClass of sessionEntry.session?.testcases?.data ?? []) {
        for (const testcase of testClass.testcases ?? []) {
            if (!testcase.name?.includes('|tests:')) {
                skipped += 1;
                continue;
            }
            testcase.link = linkFor(testcase.name);
            linked += 1;
        }
    }
}

writeFileSync(reportPath, JSON.stringify(report, null, 2));
console.log(`Added ${linked} source link(s) to ${basename(reportPath)} (${skipped} untagged testcase(s) skipped).`);
