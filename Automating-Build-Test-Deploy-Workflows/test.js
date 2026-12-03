const http = require('http');

console.log('Running basic application tests...');

// Test 1: Check if app.js exists
const fs = require('fs');
if (fs.existsSync('./app.js')) {
  console.log('✓ app.js file exists');
} else {
  console.log('✗ app.js file missing');
  process.exit(1);
}

// Test 2: Check if package.json is valid
try {
  const pkg = require('./package.json');
  if (pkg.name && pkg.version) {
    console.log('✓ package.json is valid');
  } else {
    throw new Error('Invalid package.json');
  }
} catch (error) {
  console.log('✗ package.json validation failed:', error.message);
  process.exit(1);
}

console.log('All tests passed!');
