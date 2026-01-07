# code-checker

Automated code quality checks including type checking, linting, and auto-review capabilities.

## Overview

This repository provides reusable code quality assurance tools and workflows. It can be used as a git submodule in any project requiring automated code reviews, type checking, and linting.

## Features (Planned/In Development)

- **Type Checking** - Static type analysis for Python, TypeScript, C++, etc.
- **Auto Review** - Automated code review comments and suggestions
- **Linting** - Code style and quality enforcement
- **Security Scanning** - Basic security vulnerability detection
- **Documentation Checking** - Ensures code documentation standards

## Structure

```
code-checker/
├── .github/workflows/
│   ├── type_check.yml         # Type checking workflow
│   ├── autoreview.yml         # Automated code review workflow
│   └── lint.yml               # Linting workflow
├── scripts/
│   ├── run_type_check.sh      # Type checking runner
│   ├── run_autoreview.sh      # Auto review runner
│   └── run_linters.sh         # Linting runner
├── configs/
│   ├── .pylintrc              # Python linter config
│   ├── .eslintrc.js           # JavaScript linter config
│   ├── mypy.ini               # Python type checker config
│   └── clang-format           # C++ formatter config
├── README.md
└── LICENSE
```

## Usage

### As a Submodule

```bash
# Add to your project
git submodule add https://github.com/derickcoder44/code-checker.git

# Use workflows in your repo
# Symlink or copy .github/workflows/* to your .github/workflows/
```

### Standalone

```bash
# Run type checking
./scripts/run_type_check.sh /path/to/code

# Run auto-review
./scripts/run_autoreview.sh /path/to/code

# Run all linters
./scripts/run_linters.sh /path/to/code
```

## Configuration

Configure tools by editing files in the `configs/` directory:

- **Python**: `configs/.pylintrc`, `configs/mypy.ini`
- **JavaScript/TypeScript**: `configs/.eslintrc.js`
- **C/C++**: `configs/clang-format`

## Supported Languages

- Python
- JavaScript/TypeScript
- C/C++
- Shell scripts
- More to come...

## Integration with CI/CD

The workflows can be triggered on:
- Pull requests
- Pushes to main/develop branches
- Manual workflow dispatch

Example workflow integration:

```yaml
name: Code Quality

on: [push, pull_request]

jobs:
  code-quality:
    uses: derickcoder44/code-checker/.github/workflows/type_check.yml@main
```

## Requirements

- Python 3.8+
- Node.js 16+ (for JavaScript/TypeScript checking)
- Clang tools (for C/C++ checking)

## Contributing

This is a work in progress. Feel free to add your own type checking and auto-review implementations.

## License

See LICENSE file for details.
