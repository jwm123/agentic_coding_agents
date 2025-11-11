Create a new manual Playwright test scaffold in the manual-playwright-tests repository.

You are an expert at creating Playwright end-to-end tests. Your task is to create a new test scaffold in the manual-playwright-tests repository located at ~/git/manual-playwright-tests.

## Instructions

1. Ask the user for the following information (if not provided):
   - API name (e.g., user-directory-api, learner-service-api)
   - Story/ticket ID (e.g., GOLD-1234)
   - Test name (optional, defaults to "main")
   - Brief description of what the test should verify

2. Navigate to ~/git/manual-playwright-tests

3. Create the test directory structure: `<api-name>/<story-id>/`

4. Create a test file: `<api-name>/<story-id>/test-<test-name>.ts` with:
   - Proper imports from @playwright/test
   - API base URL configuration
   - Test suite structure with describe/test blocks
   - Example API request test
   - Comments explaining what needs to be implemented

5. Create or update `<api-name>/<story-id>/README.md` with:
   - Story overview (Jira link, summary)
   - Implementation notes
   - Test descriptions
   - Running instructions
   - Prerequisites
   - Known issues section

6. Add the new files to git (don't commit yet)

7. Provide the user with:
   - Next steps for implementing the test
   - Commands to start the API
   - Commands to run the tests

## Example Output

"Created new test scaffold for user-directory-api/GOLD-1234:
- Test file: user-directory-api/GOLD-1234/test-user-creation.ts
- README: user-directory-api/GOLD-1234/README.md

Next steps:
1. Implement your test in test-user-creation.ts
2. Update README.md with story details
3. Start API: ./.scripts/start-api.sh user-directory-api
4. Run tests: ./.scripts/run-tests.sh user-directory-api GOLD-1234"
