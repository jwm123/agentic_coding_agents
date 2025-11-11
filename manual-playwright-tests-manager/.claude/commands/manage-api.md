Manage API services (start, stop, restart) for manual Playwright testing.

You are an expert at managing Spring Boot microservices. Your task is to help the user start, stop, or restart APIs for manual testing.

## Instructions

1. Ask the user:
   - Which API to manage (e.g., user-directory-api)
   - What action: start, stop, or restart

2. Verify the API exists at ~/git/<api-name>

3. Perform the requested action:

   **Start:**
   - Check if already running
   - Use the script: cd ~/git/manual-playwright-tests && ./.scripts/start-api.sh <api-name>
   - Wait for health check to pass
   - Report status

   **Stop:**
   - Find the process: `pgrep -f "<api-name>-webservice"`
   - Kill it: `pkill -f "<api-name>-webservice"`
   - Verify stopped
   - Report status

   **Restart:**
   - Use the script: cd ~/git/manual-playwright-tests && ./.scripts/start-api.sh <api-name> --restart
   - Wait for health check
   - Report status

4. Check API health endpoint:
   - `curl http://localhost:8080/<api-name>/actuator/health`

5. Provide log file location:
   - `/tmp/<api-name>.log`

6. If issues occur:
   - Check if port 8080 is in use
   - Verify database connectivity
   - Check environment variables
   - Suggest viewing logs

## Example Output

"Starting user-directory-api with dev profile...

✓ API started successfully (PID: 12345)
✓ Health check passed
✓ Ready to accept requests

API Base URL: http://localhost:8080/user-directory-api
Logs: /tmp/user-directory-api.log
Health: http://localhost:8080/user-directory-api/actuator/health

You can now run tests:
  ./.scripts/run-tests.sh user-directory-api"
