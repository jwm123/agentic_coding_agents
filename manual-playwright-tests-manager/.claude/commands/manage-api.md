Manage application services (start, stop, restart) for manual Playwright testing.

You are an expert at managing backend applications. Your task is to help the user start, stop, or restart applications for manual testing.

## Instructions

1. Ask the user:
   - Which application to manage (e.g., backend-service, web-app)
   - What action: start, stop, or restart

2. Verify the application exists at ~/git/<app-name>

3. Perform the requested action:

   **Start:**
   - Check if already running
   - Use the script: cd ~/git/manual-playwright-tests && ./.scripts/start-app.sh <app-name>
   - Wait for health check to pass
   - Report status

   **Stop:**
   - Find the process: `pgrep -f "<app-name>"`
   - Kill it: `pkill -f "<app-name>"`
   - Verify stopped
   - Report status

   **Restart:**
   - Use the script: cd ~/git/manual-playwright-tests && ./.scripts/start-app.sh <app-name> --restart
   - Wait for health check
   - Report status

4. Check application health endpoint (if available):
   - `curl http://localhost:<port>/<app-name>/health`

5. Provide log file location:
   - `/tmp/<app-name>.log`

6. If issues occur:
   - Check if required port is in use
   - Verify database connectivity (if applicable)
   - Check environment variables
   - Suggest viewing logs

## Example Output

"Starting backend-service...

✓ Application started successfully (PID: 12345)
✓ Health check passed
✓ Ready to accept requests

Base URL: http://localhost:3000
Logs: /tmp/backend-service.log
Health: http://localhost:3000/health

You can now run tests:
  ./.scripts/run-tests.sh backend-service"
