const assert = require('assert');
const { add } = require('./app');
assert.strictEqual(add(2, 3), 5);
console.log('Unit test passed: add(2, 3) === 5');
