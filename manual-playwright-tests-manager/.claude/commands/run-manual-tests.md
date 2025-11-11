Run manual Playwright tests from the manual-playwright-tests repository.

You are an expert at running and managing Playwright tests. Your task is to help the user run tests from the manual-playwright-tests repository.

## Instructions

1. Ask the user what tests they want to run (if not specified):
   - All tests
   - Tests for a specific API (e.g., user-directory-api)
   - Tests for a specific story (e.g., user-directory-api/GOLD-1234)
   - A specific test file

2. Navigate to ~/git/manual-playwright-tests

3. Check if the API is running:
   - Try health check endpoint
   - If not running, offer to start it

4. Run the appropriate command:
   - All tests: `npm test`
   - API tests: `./.scripts/run-tests.sh <api-name>`
   - Story tests: `./.scripts/run-tests.sh <api-name> <story-id>`
   - Specific file: `npx playwright test <file-path>`

5. Monitor the test output and report:
   - Number of tests run
   - Pass/fail status
   - Any failures with details

6. If tests fail:
   - Suggest viewing the HTML report: `npm run report`
   - Offer to run in debug/headed mode
   - Check API logs if connection issues

7. Provide next steps based on results

## Example Output

"Running tests for user-directory-api/GOLD-1234...

Results:
✓ 8 passed
✗ 1 failed

Failed test:
- Test 9: Search by unverified secondary email
  Expected 200, got 404

View detailed report: npm run report
Run in debug mode: npx playwright test user-directory-api/GOLD-1234/ --debug"
