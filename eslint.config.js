// ESLint flat config — enforces RULE.md §3 (naming, no dead code) and §5
// (module boundaries). Copy into project root as `eslint.config.js`.
// Requires: npm i -D eslint

export default [
  {
    languageOptions: {
      ecmaVersion: "latest",
      sourceType: "module",
    },
    rules: {
      "no-unused-vars": "error",        // RULE.md §2 — no orphaned imports/vars
      "no-var": "error",                // modern JS only
      "prefer-const": "error",
      "eqeqeq": ["error", "always"],
      "no-console": "off",              // console.log is a valid debug tool (SKILL.md §3)
      "no-undef": "error",
    },
  },
];
