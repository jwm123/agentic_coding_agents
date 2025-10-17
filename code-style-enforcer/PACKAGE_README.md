# Code Style Enforcer Agent - Distribution Package

## 📦 What's Included

This package contains everything needed to add automated code style enforcement to Claude Code:

```
code-style-enforcer-package/
├── agents/
│   └── code-style-enforcer.md         # Main agent logic and rules
├── commands/
│   └── code-style.md                  # Slash command definition
├── code-style-config.json             # Default configuration
├── install.sh                         # Automated installation script
├── INSTALL.md                         # Installation instructions
├── README.md                          # Usage guide and examples
└── PACKAGE_README.md                  # This file
```

## 🎯 What It Does

The Code Style Enforcer Agent automatically:
- ✅ Standardizes test naming: `{method}_When_{scenario}_Expect_{result}`
- ✅ Expands abbreviations to descriptive variable names
- ✅ Fixes formatting issues (spacing, blank lines, imports)
- ✅ Runs tests to verify changes don't break anything
- ✅ Creates detailed reports with severity levels
- ✅ Supports multiple scopes (entire project, modified files, specific modules)

## 🚀 Quick Install

### For Users

```bash
# 1. Unzip or clone the package
cd code-style-enforcer-package

# 2. Run the installer
./install.sh

# 3. Open Claude Code and type:
/code-style
```

### For Teams

**Option 1: Internal Git Repository**
```bash
# Host on internal git
git clone https://your-company/code-style-enforcer-agent.git
cd code-style-enforcer-agent
./install.sh
```

**Option 2: Shared Network Drive**
```bash
# Copy from shared drive
cp -r /shared/tools/code-style-enforcer-package ~/
cd ~/code-style-enforcer-package
./install.sh
```

**Option 3: Package Manager**
```bash
# If you package it as npm/brew/etc
npm install -g @your-company/claude-code-style-enforcer
```

## 📋 Requirements

- **Claude Code** - Must be installed
- **Java/Maven** - For Java project analysis
- **Git** - (Optional) For "modified files only" mode
- **Bash** - For install script (Mac/Linux/WSL)

## 🔧 Customization

After installation, customize for your team:

1. **Edit Configuration** (`~/.claude/code-style-config.json`):
   ```json
   {
     "testNamingPattern": "{method}_When_{scenario}_Expect_{result}",
     "excludePatterns": ["**/generated/**", "**/target/**"],
     "autoFixSeverity": ["CRITICAL", "HIGH"]
   }
   ```

2. **Add Team-Specific Abbreviations**:
   ```json
   "commonAbbreviationsToExpand": {
     "wqi": "workQueueItem",
     "yourAbbr": "yourExpansion"
   }
   ```

3. **Adjust Auto-Fix Behavior**:
   ```json
   "runTestsAfterFix": true,
   "createBackupBranch": true
   ```

## 📖 Usage Examples

### Basic Usage
```
User: /code-style
Agent: What scope should I analyze?
User: 2 (Modified files only)
Agent: Found 5 issues. Fix automatically?
User: yes
Agent: ✅ Fixed 5 issues, all tests passing
```

### Advanced Usage
```
User: /code-style
Agent: What scope?
User: 3 (Specific module)
Agent: Which module?
User: commons-workflow-engine
Agent: Found 23 issues (10 CRITICAL, 8 HIGH, 5 MEDIUM)
User: Fix CRITICAL and HIGH only
Agent: ✅ Fixed 18 issues
```

## 🌟 Features

### Intelligent Analysis
- Detects test naming patterns automatically
- Identifies common abbreviations
- Understands code context
- Severity-based prioritization

### Safe Operations
- Creates backup branches automatically
- Runs tests after each change
- Reverts if tests fail
- Detailed change reports

### Flexible Scopes
1. **Entire Project** - Analyze all Java files
2. **Modified Files** - Only git-changed files
3. **Specific Module** - Target one module
4. **Specific Files** - Cherry-pick files

### Team-Friendly
- Customizable rules
- Shareable configuration
- Consistent across team
- CI/CD integration ready

## 🔄 Updates

To update to a new version:

```bash
# Backup your config
cp ~/.claude/code-style-config.json ~/code-style-config.backup.json

# Get new version
cd code-style-enforcer-package
git pull  # or download new package

# Run installer
./install.sh

# Restore custom settings if needed
# Merge your backed-up config with new config
```

## 🐛 Troubleshooting

### Installation Issues
```bash
# Check installation
ls -la ~/.claude/agents/code-style-enforcer.md
ls -la ~/.claude/commands/code-style.md

# Verify permissions
chmod 644 ~/.claude/agents/code-style-enforcer.md
chmod 644 ~/.claude/commands/code-style.md
```

### Command Not Working
1. Restart Claude Code
2. Check file extensions (must be `.md`)
3. Verify files are in correct directories

### Agent Not Found
```bash
# Reinstall
cd code-style-enforcer-package
./install.sh
```

## 📊 What Gets Fixed

### Test Naming
**Before:**
```java
void handleCreate_then_doCreateCalled() { }
```
**After:**
```java
void handleCreate_When_ValidDTO_Expect_DoCreateCalled() { }
```

### Variable Naming
**Before:**
```java
var wqiCaptor = ArgumentCaptor.forClass(WorkQueueItemDTO.class);
```
**After:**
```java
var workQueueItemCaptor = ArgumentCaptor.forClass(WorkQueueItemDTO.class);
```

### Formatting
**Before:**
```java
package com.example;


import java.util.List;
```
**After:**
```java
package com.example;

import java.util.List;
```

## 🤝 Sharing with Your Team

### Via Git
```bash
# Create a repo
git init code-style-enforcer-agent
cd code-style-enforcer-agent
cp -r /path/to/package/* .
git add .
git commit -m "Initial commit: Code Style Enforcer Agent"
git remote add origin https://your-git-server/code-style-enforcer-agent.git
git push -u origin main

# Team members can then:
git clone https://your-git-server/code-style-enforcer-agent.git
cd code-style-enforcer-agent
./install.sh
```

### Via Zip File
```bash
# Create distributable zip
cd ~/.claude
zip -r code-style-enforcer-agent.zip code-style-enforcer-package/

# Share the zip file
# Recipients can:
unzip code-style-enforcer-agent.zip
cd code-style-enforcer-package
./install.sh
```

### Team Configuration
Create a team config file:
```json
// team-config.json
{
  "testNamingPattern": "{method}_When_{scenario}_Expect_{result}",
  "excludePatterns": [
    "**/generated/**",
    "**/target/**",
    "**/legacy/**"
  ],
  "commonAbbreviationsToExpand": {
    "wqi": "workQueueItem",
    "cfg": "configuration",
    "svc": "service"
  },
  "autoFixSeverity": ["CRITICAL", "HIGH"]
}
```

Share this config with the team to use instead of default.

## 📈 Success Metrics

After rolling out to your team, you should see:
- ✅ Fewer code style comments in PRs
- ✅ More consistent codebase
- ✅ Faster code reviews
- ✅ Better test readability
- ✅ Reduced onboarding time for new developers

## 🎓 Training Your Team

### Quick Start Guide for Team Members

**Step 1: Install**
```bash
./install.sh
```

**Step 2: Try It**
```
Open Claude Code
Type: /code-style
Choose: Modified files only
```

**Step 3: Make It Routine**
- Run before committing
- Run after code review feedback
- Run periodically on your modules

### Best Practices for Teams

1. **Run on modified files before commits**
   - Catches issues early
   - Keeps PRs clean

2. **Include in PR checklist**
   - ✅ Code style enforcer run
   - ✅ All tests passing
   - ✅ No CRITICAL issues

3. **Periodic cleanups**
   - Monthly: Run on high-traffic modules
   - Quarterly: Run on entire codebase

4. **Customize for your team**
   - Add your common abbreviations
   - Exclude legacy code if needed
   - Adjust severity thresholds

## 📞 Support

### For Questions
- Read the README.md for detailed usage
- Check INSTALL.md for installation help
- Review the agent file for customization options

### For Issues
- Check troubleshooting section above
- Verify installation with `ls -la ~/.claude/`
- Try reinstalling with `./install.sh`

### For Customization
- Edit `~/.claude/code-style-config.json`
- Modify agent rules in `~/.claude/agents/code-style-enforcer.md`
- Add team-specific patterns

## 📄 License

[Add your license here - e.g., MIT, Apache 2.0, Proprietary]

## 🙏 Credits

Created for teams using Claude Code to maintain consistent, high-quality code style across Java projects.

---

**Ready to distribute?** Package this up and share with your team! 🚀
