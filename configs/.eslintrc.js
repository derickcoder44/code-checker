// ESLint configuration for JavaScript/TypeScript linting
module.exports = {
  env: {
    browser: true,
    es2021: true,
    node: true,
  },
  extends: [
    'eslint:recommended',
  ],
  parserOptions: {
    ecmaVersion: 12,
    sourceType: 'module',
  },
  rules: {
    // Customize rules here
    'no-console': 'warn',
    'no-unused-vars': 'warn',
  },
};
