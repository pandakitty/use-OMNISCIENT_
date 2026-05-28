#!/bin/bash
# 1. Ensure the logs directory exists
mkdir -p /logs/verifier

# 2. Run the test and redirect all output (so you can see it in logs)
npm test -- tests/spatial_engine.test.ts > /logs/verifier/test_output.log 2>&1

# 3. Capture the exit code of the test
if [ $? -eq 0 ]; then
    echo "1" > /logs/verifier/reward.txt
else
    echo "0" > /logs/verifier/reward.txt
fi