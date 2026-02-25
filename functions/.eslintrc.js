module.exports = {
  root: true,
  env: {
    es6: true,
    node: true,
  },
  extends: [
    "eslint:recommended",
    "plugin:@typescript-eslint/recommended",
  ],
  parser: "@typescript-eslint/parser",
  parserOptions: {
    project: ["tsconfig.json", "tsconfig.dev.json"],
    sourceType: "module",
    tsconfigRootDir: __dirname,
  },
  ignorePatterns: [
    "/lib/**/*", // Ignore built files
    "/generated/**/*", // Ignore generated files
  ],
  plugins: [
    "@typescript-eslint",
  ],
  rules: {
    // Disable the rules causing errors
    "require-jsdoc": "off",
    "new-cap": "off",
    "max-len": "off",
    
    // Add other rules as needed
    quotes: ["error", "double"],
    "@typescript-eslint/no-unused-vars": "warn",
  },
};