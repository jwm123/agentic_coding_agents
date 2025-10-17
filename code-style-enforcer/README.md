# Code Style Enforcer Agent - Quick Start Guide

## Overview

The Code Style Enforcer Agent automatically analyzes and fixes code style issues in Java projects, ensuring compliance with Parchment Google Style guidelines.

## Features

✅ **Test Naming Convention Enforcement**
- Standardizes test names to: `{methodName}_When_{scenario}_Expect_{result}`
- Detects and fixes variations like `_then_`, `_when_`, or unstructured names

✅ **Variable Naming Improvements**
- Expands abbreviations to descriptive names
- Flags non-descriptive variable names
- Maintains consistency across codebase

✅ **Code Formatting Fixes**
- Corrects blank line spacing
- Fixes indentation issues
- Ensures proper import organization

✅ **Safe & Verified Changes**
- Runs tests after each fix
- Creates backup branch automatically
- Reverts changes if tests fail

## Quick Start

### Option 1: Slash Command (Recommended)

Simply type in Claude Code:
```
/code-style
```

The agent will ask you what scope to analyze:
1. Entire project
2. Modified files only (git diff)
3. Specific module/directory
4. Specific files

### Option 2: Direct Invocation

Type in Claude Code:
```
Please run the code-style-enforcer agent on [scope]
```

### Option 3: As Part of Workflow

Add to your commit workflow:
```
Before committing, run /code-style on modified files
```

## Usage Examples

### Example 1: Check Modified Files Before Commit
```
User: /code-style
Agent: What scope should I analyze?
User: 2 (Modified files only)
Agent: [Analyzes git diff, provides report]
Agent: Found 5 issues in 2 files. Fix all automatically?
User: yes
Agent: [Fixes issues, runs tests, provides summary]
```

### Example 2: Clean Up Entire Module
```
User: /code-style
Agent: What scope should I analyze?
User: 3 (Specific module)
Agent: Which module path?
User: commons-workflow-engine
Agent: [Analyzes module, provides detailed report]
User: Fix CRITICAL and HIGH only
Agent: [Applies fixes, verifies tests]
```

### Example 3: Fix Specific Files
```
User: /code-style
Agent: What scope should I analyze?
User: 4 (Specific files)
Agent: Which files?
User: AbstractWorkQueueItemControllerTest.java, WorkQueueItemConsumerTest.java
Agent: [Analyzes specified files]
```

## Configuration

Customize behavior by editing: `~/.claude/code-style-config.json`

### Common Customizations

**Exclude certain directories:**
```json
"excludePatterns": [
  "**/generated/**",
  "**/target/**",
  "**/legacy-module/**"
]
```

**Auto-fix only critical issues:**
```json
"autoFixSeverity": ["CRITICAL"]
```

**Skip test execution:**
```json
"runTestsAfterFix": false
```

**Add project-specific abbreviations:**
```json
"commonAbbreviationsToExpand": {
  "wqi": "workQueueItem",
  "customAbbr": "customExpansion"
}
```

## What Gets Fixed

### Test Naming ✅
**Before:**
```java
void handleCreate_then_doCreateCalled() { }
void testUserLogin() { }
```

**After:**
```java
void handleCreate_When_ValidDTO_Expect_DoCreateCalled() { }
void userLogin_When_ValidCredentials_Expect_UserLoggedIn() { }
```

### Variable Naming ✅
**Before:**
```java
var wqiCaptor = ArgumentCaptor.forClass(WorkQueueItemDTO.class);
var usrDTO = new UserDTO();
```

**After:**
```java
var workQueueItemCaptor = ArgumentCaptor.forClass(WorkQueueItemDTO.class);
var userDTO = new UserDTO();
```

### Formatting ✅
**Before:**
```java
package com.example;


import java.util.List;
criteriaBuilder.literal(param),criteriaBuilder.literal( subParam)
```

**After:**
```java
package com.example;

import java.util.List;
criteriaBuilder.literal(param), criteriaBuilder.literal(subParam)
```

## Integration with Git Workflow

### Pre-Commit Hook
Add to `.git/hooks/pre-commit`:
```bash
#!/bin/bash
# Run code style checks on staged files
echo "Running code style checks..."
claude-cli "/code-style modified files only"
```

### Pull Request Preparation
```bash
# Create feature branch
git checkout -b feature/my-feature

# Make your changes
# ...

# Before creating PR, clean up code style
# In Claude Code: /code-style modified files

# Commit with clean code
git add .
git commit -m "feat: add new feature"
```

## Output Reports

### Analysis Report
```markdown
# Code Style Analysis Report
Generated: 2025-10-17 09:00:00
Scope: Modified files only

## Summary
- Total files analyzed: 3
- Files with issues: 2
- Total issues found: 8

## Issues by Severity

### CRITICAL (Must Fix) - 3 issues
1. AbstractWorkQueueItemControllerTest.java:66 - Test naming violation
2. AbstractWorkQueueItemControllerTest.java:78 - Test naming violation
...

### HIGH (Should Fix) - 3 issues
1. AbstractWorkQueueItemControllerTest.java:81 - Abbreviated variable: wqiCaptor
...

### MEDIUM (Nice to Have) - 2 issues
1. AbstractWorkQueueItemControllerTest.java:2 - Double blank line
...
```

### Fix Summary Report
```markdown
# Code Style Fixes Applied
Completed: 2025-10-17 09:05:00

## Summary
✅ Files modified: 2
✅ Issues fixed: 8
✅ Tests passing: 48/48

## Changes by File

### AbstractWorkQueueItemControllerTest.java
- Fixed 10 test naming violations
- Fixed 1 variable naming issue
- Fixed 1 formatting issue

### Changes Detail
- wqiCaptor → workQueueItemCaptor
- handleCreate_then_doCreateCalled() → handleCreate_When_ValidDTO_Expect_DoCreateCalled()
- Removed double blank line after package declaration

## Test Results
✅ All 48 tests passed successfully
- AbstractWorkQueueItemControllerTest: 10/10
- AbstractWorkQueueConfigurationControllerTest: 16/16
- WorkQueueItemConsumerTest: 22/22
```

## Troubleshooting

### Agent Not Found
Ensure the agent file exists:
```bash
ls ~/.claude/agents/code-style-enforcer.md
```

### Tests Failing After Fix
The agent automatically reverts changes that cause test failures. If you see this:
1. Review the reported issue
2. It might need manual intervention
3. Check if the test itself needs updating

### Want to Customize Naming Pattern
Edit `~/.claude/code-style-config.json`:
```json
"testNamingPattern": "your_custom_pattern"
```

### False Positives
Add exclusions to config:
```json
"excludePatterns": ["**/path/to/special/files/**"]
```

## Tips & Best Practices

1. **Run on modified files before committing**
   - Catches issues early
   - Keeps PRs clean

2. **Run on entire module periodically**
   - Maintains consistency
   - Catches drift over time

3. **Review the report first**
   - Understand what will change
   - Catch any false positives

4. **Start with CRITICAL/HIGH only**
   - Less overwhelming for large codebases
   - Can address MEDIUM issues later

5. **Use with other tools**
   - Complements but doesn't replace linters
   - Works alongside checkstyle, spotless, etc.

## Advanced Usage

### Batch Processing Multiple Modules
```
User: Run /code-style on these modules one at a time:
- commons-workflow-engine
- commons-workflow-integration
- commons-workflow-starter

Fix CRITICAL and HIGH issues only, run tests after each module.
```

### Custom Analysis
```
User: Analyze only test files in src/test/java that were modified in the last week
Agent: [Uses git log + grep to find files, then analyzes]
```

### Generate Report Only (No Fixes)
```
User: /code-style
Agent: What scope?
User: Entire project
Agent: Found 45 issues. Fix them?
User: 4 (Generate report only)
Agent: [Generates markdown report, no changes made]
```

## Integration with CI/CD

While the agent runs locally, you can integrate it into CI:

```yaml
# .github/workflows/code-style-check.yml
name: Code Style Check
on: [pull_request]
jobs:
  style-check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Check Code Style
        run: |
          # Add claude-cli code style check here
          # Fail if critical issues found
```

## Support & Updates

- Agent config: `~/.claude/agents/code-style-enforcer.md`
- User config: `~/.claude/code-style-config.json`
- Slash command: `~/.claude/commands/code-style.md`

To update the agent, simply edit the agent file with new rules or patterns.

## Success Stories

After implementing this agent:
- ✅ Reduced code review time by catching style issues automatically
- ✅ Improved test readability with consistent naming
- ✅ Eliminated common abbreviation-related confusion
- ✅ Maintained consistent code style across team

---

**Need help?** Just ask in Claude Code:
```
"How do I use the code-style-enforcer agent?"
```
