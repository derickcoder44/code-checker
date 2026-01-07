#!/bin/bash
# Run all linters on codebase
set -e

TARGET_DIR=${1:-.}
LANGUAGE=${2:-all}

echo "Running linters on: $TARGET_DIR (language: $LANGUAGE)"

run_python_linters() {
  echo "Running Python linters..."
  # pylint "$TARGET_DIR"/**/*.py
  # flake8 "$TARGET_DIR"
  # black --check "$TARGET_DIR"
  echo "  [TODO] Add Python linting"
}

run_javascript_linters() {
  echo "Running JavaScript linters..."
  # eslint "$TARGET_DIR"/**/*.js
  # prettier --check "$TARGET_DIR"
  echo "  [TODO] Add JavaScript linting"
}

run_cpp_linters() {
  echo "Running C++ linters..."
  # clang-format --dry-run --Werror "$TARGET_DIR"/**/*.cpp
  echo "  [TODO] Add C++ linting"
}

run_shell_linters() {
  echo "Running shell linters..."
  # shellcheck "$TARGET_DIR"/**/*.sh
  echo "  [TODO] Add shell linting"
}

case $LANGUAGE in
  python)
    run_python_linters
    ;;
  javascript)
    run_javascript_linters
    ;;
  cpp)
    run_cpp_linters
    ;;
  shell)
    run_shell_linters
    ;;
  all)
    run_python_linters
    run_javascript_linters
    run_cpp_linters
    run_shell_linters
    ;;
  *)
    echo "Unknown language: $LANGUAGE"
    exit 1
    ;;
esac

echo "Linting complete!"
