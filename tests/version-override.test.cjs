const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

// Removing the assignment trap must restore the original version and fail these tests.
const tweak = path.join(__dirname, '../Tweak.x');
const source = fs.existsSync(tweak) ? fs.readFileSync(tweak, 'utf8') : '';
const block = source.match(/kVersionOverrideJS\s*=([\s\S]*?);\n/);
const script = block ? [...block[1].matchAll(/@?("(?:[^"\\]|\\.)*")/g)]
  .map(match => JSON.parse(match[1])).join('') : '';

function inject(window = {}) {
  vm.runInNewContext(script, { window });
  return window;
}

test('overrides the index.html assignment while preserving the factory fields', () => {
  const window = inject();
  window.GlobalsFactory = { version: 'v3.5.37', hostUrl: 'https://example.test/', appId: 77 };
  assert.equal(window.GlobalsFactory.version, '99.99.99');
  assert.equal(window.GlobalsFactory.hostUrl, 'https://example.test/');
  assert.equal(window.GlobalsFactory.appId, 77);
});

test('overrides an already initialized factory', () => {
  const window = inject({ GlobalsFactory: { version: 'v3.5.37' } });
  assert.equal(window.GlobalsFactory.version, '99.99.99');
});

test('handles replacement and later version writes without a timer', () => {
  const window = inject();
  window.GlobalsFactory = null;
  window.GlobalsFactory = { version: '3.5.38' };
  vm.runInNewContext("'use strict'; window.GlobalsFactory.version = '3.5.39';", { window });
  assert.equal(window.GlobalsFactory.version, '99.99.99');
});

test('injecting twice retains the factory and enforced version', () => {
  const window = inject({ GlobalsFactory: { version: '3.5.37', appId: 77 } });
  inject(window);
  assert.equal(window.GlobalsFactory.version, '99.99.99');
  assert.equal(window.GlobalsFactory.appId, 77);
});
