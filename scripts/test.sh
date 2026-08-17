#!/usr/bin/env bash
set -e

echo "[TEST] Running DevOps Lab 1 Test Suite..."

echo "[TEST] Checking code syntax & linter..."
npm run lint

echo "[TEST] Running Jest Unit & Integration Tests..."
npm test

echo "[TEST] All tests passed successfully!"
