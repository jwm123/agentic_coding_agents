# Abbreviation Management Guide

The Code Style Enforcer includes powerful tools for managing abbreviation mappings used to expand variable names.

## Quick Start

### In Claude Code (Interactive)
```
/manage-abbreviations
```

### Command Line (Direct)
```bash
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh list
```

## Available Methods

### Method 1: Claude Code Slash Command (Recommended)

**Interactive Mode:**
```
/manage-abbreviations

# Then follow the prompts to:
# - List current abbreviations
# - Add new abbreviations
# - Remove abbreviations
# - Search for abbreviations
# - Export for team sharing
```

**Direct Commands:**
```
/manage-abbreviations list
/manage-abbreviations add acct = account
/manage-abbreviations remove temp
/manage-abbreviations search user
```

### Method 2: Command Line Script

**List all abbreviations:**
```bash
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh list
```

**Add an abbreviation:**
```bash
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh add acct account
```

**Remove an abbreviation:**
```bash
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh remove temp
```

**Search abbreviations:**
```bash
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh search service
```

**Export abbreviations:**
```bash
# JSON format (default)
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh export json

# CSV format
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh export csv

# Markdown table
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh export md

# Plain text
~/.claude/code-style-enforcer-package/scripts/manage-abbr.sh export txt
```

### Method 3: Direct Config Edit

Edit `~/.claude/code-style-config.json`:

```json
{
  "commonAbbreviationsToExpand": {
    "acct": "account",
    "auth": "authentication",
    "cfg": "configuration",
    "wqi": "workQueueItem"
  }
}
```

**Note:** Always backup before manual editing!

## Common Operations

### List Current Abbreviations

**Claude Code:**
```
/manage-abbreviations list
```

**Command Line:**
```bash
./scripts/manage-abbr.sh list
```

**Output:**
```
Current Abbreviations:

Abbreviation → Full Name
────────────────────────────────────────
acct            → account
cfg             → configuration
wqi             → workQueueItem
...

Total: 21 abbreviations
```

### Add New Abbreviations

**Claude Code:**
```
/manage-abbreviations add acct = account
```

**Command Line:**
```bash
./scripts/manage-abbr.sh add acct account
```

**Multiple at once (Claude Code):**
```
Add these abbreviations:
- acct = account
- auth = authentication
- impl = implementation
```

### Remove Abbreviations

**Claude Code:**
```
/manage-abbreviations remove temp
```

**Command Line:**
```bash
./scripts/manage-abbr.sh remove temp
```

### Search Abbreviations

**Claude Code:**
```
/manage-abbreviations search user
```

**Command Line:**
```bash
./scripts/manage-abbr.sh search user
```

**Output:**
```
Searching for: "user"

Abbreviation → Full Name
────────────────────────────────────────
usr             → user
usrSvc          → userService

Found: 2 matches
```

### Export Abbreviations

**For Team Sharing:**

1. **Export to file:**
   ```bash
   ./scripts/manage-abbr.sh export csv
   ```

2. **Share with team** (email, Slack, git)

3. **Team members import** by editing their config or using the Claude Code command

## Team Sharing Workflow

### Option 1: Export/Import Files

**Team Lead:**
```bash
# Export current abbreviations
./scripts/manage-abbr.sh export json

# Share ~/abbreviations-export.json with team
```

**Team Members:**
```bash
# Copy shared file
cp /shared/abbreviations-export.json ~/.claude/

# Merge into config (in Claude Code)
/manage-abbreviations import ~/abbreviations-export.json
```

### Option 2: Git Repository

**Commit config to repo:**
```bash
# In your project root
mkdir -p .claude
cp ~/.claude/code-style-config.json .claude/

git add .claude/code-style-config.json
git commit -m "Add team abbreviation mappings"
git push
```

**Team members:**
```bash
git pull

# Copy to their Claude config
cp .claude/code-style-config.json ~/.claude/
```

### Option 3: Documentation

Create a team wiki page:

```markdown
# Team Abbreviation Standards

| Abbreviation | Full Name | Usage |
|--------------|-----------|-------|
| acct | account | User accounts |
| auth | authentication | Auth services |
| cfg | configuration | Config classes |
| impl | implementation | Implementation classes |
| mgr | manager | Manager classes |
| repo | repository | Data repositories |
| svc | service | Service classes |

To add these to your Code Style Enforcer:
/manage-abbreviations [add commands]
```

## Default Abbreviations

The package comes with 21 default abbreviations:

| Abbreviation | Expansion |
|--------------|-----------|
| arr | array |
| cfg | configuration |
| curr | current |
| idx | index |
| max | maximum |
| mgr | manager |
| min | minimum |
| msg | message |
| num | number |
| obj | object |
| prev | previous |
| pwd | password |
| repo | repository |
| req | request |
| resp | response |
| str | string |
| svc | service |
| temp | temporary |
| usr | user |
| val | value |
| wqi | workQueueItem |

## Best Practices

### 1. Naming Conventions

**Good abbreviations:**
- ✅ `acct` → `account` (clear, common)
- ✅ `cfg` → `configuration` (well-known)
- ✅ `auth` → `authentication` (standard)

**Avoid:**
- ❌ `a` → `account` (too short)
- ❌ `thingy` → `something` (not descriptive)
- ❌ `xyz` → `crossYieldZone` (unclear)

### 2. Team Alignment

- Document your team's abbreviations
- Share the config file in your repo
- Review and update quarterly
- Add new ones as patterns emerge

### 3. Project-Specific

Add project-specific abbreviations:
```bash
# Domain-specific
./scripts/manage-abbr.sh add wqi workQueueItem
./scripts/manage-abbr.sh add lrn learner
./scripts/manage-abbr.sh add cred credential

# Service-specific
./scripts/manage-abbr.sh add mbr member
./scripts/manage-abbr.sh add ord order
./scripts/manage-abbr.sh add inv inventory
```

### 4. Consistency

Once added, the Code Style Enforcer will:
- Automatically expand abbreviations in variable names
- Flag abbreviated names in code reviews
- Suggest full names in reports

## Validation Rules

### Abbreviation Format
- Must be lowercase
- Alphanumeric only (no spaces, hyphens, underscores)
- 2+ characters minimum
- Examples: `usr`, `cfg`, `acct`

### Expansion Format
- Must be descriptive (3+ characters)
- camelCase or lowercase
- Examples: `user`, `configuration`, `userAccount`

## Safety Features

### Automatic Backups

Before any modification, a backup is created:
```
~/.claude/backups/code-style-config.json.backup.20251017_093000
```

### Restore from Backup

**If something goes wrong:**
```bash
# List backups
ls -lt ~/.claude/backups/

# Restore
cp ~/.claude/backups/code-style-config.json.backup.20251017_093000 \
   ~/.claude/code-style-config.json
```

### Validation

After modifications, the tool validates:
- JSON syntax is correct
- No duplicate entries
- Proper format

## Integration with Code Style Enforcer

After modifying abbreviations:

1. **Test on a file:**
   ```
   /code-style
   # Choose: Specific files
   # Select a file with the abbreviation
   ```

2. **Apply to project:**
   ```
   /code-style
   # Choose: Modified files only
   ```

3. **Review changes:**
   - Check that expansions are correct
   - Ensure tests still pass
   - Verify naming makes sense in context

## Troubleshooting

### Config file not found
```bash
# Check if Code Style Enforcer is installed
ls ~/.claude/code-style-config.json

# If not found, reinstall
cd code-style-enforcer-package
./install.sh
```

### Invalid JSON after edit
```bash
# Validate JSON
cat ~/.claude/code-style-config.json | python3 -m json.tool

# If invalid, restore backup
cp ~/.claude/backups/code-style-config.json.backup.[latest] \
   ~/.claude/code-style-config.json
```

### Abbreviation not being expanded
1. Verify it's in the config:
   ```bash
   ./scripts/manage-abbr.sh list | grep [abbr]
   ```

2. Check variable name format (must match exactly)

3. Run code style enforcer in verbose mode to see decisions

## Advanced Usage

### Bulk Import from CSV

Create a CSV file:
```csv
abbreviation,expansion
acct,account
auth,authentication
impl,implementation
```

Import (in Claude Code):
```
/manage-abbreviations import ~/team-abbr.csv
```

### Pattern-Based Rules

For complex patterns, edit the agent file:
```
~/.claude/agents/code-style-enforcer.md
```

Add custom pattern matching logic.

### Context-Aware Expansion

Some abbreviations might expand differently in different contexts:
- `dto` → `dataTransferObject` (in model classes)
- `dto` → `dto` (when it's the standard convention)

Configure exclusions in `code-style-config.json`:
```json
"allowedShortVariables": ["dto", "id", "url"]
```

## Statistics & Reporting

### View Statistics

```bash
# Count abbreviations
./scripts/manage-abbr.sh list | grep "Total:"

# Export for analysis
./scripts/manage-abbr.sh export csv
```

### Team Report

Generate a report:
```bash
echo "# Team Abbreviations Report"
echo "Generated: $(date)"
echo ""
./scripts/manage-abbr.sh list
```

## Examples

### Example 1: Adding Domain Terms

```bash
# Financial application
./scripts/manage-abbr.sh add acct account
./scripts/manage-abbr.sh add txn transaction
./scripts/manage-abbr.sh add bal balance
./scripts/manage-abbr.sh add pmt payment

# Verify
./scripts/manage-abbr.sh list
```

### Example 2: Removing Outdated Terms

```bash
# Remove deprecated abbreviations
./scripts/manage-abbr.sh remove temp
./scripts/manage-abbr.sh remove tmp

# Add better alternatives
./scripts/manage-abbr.sh add temporary temporary
```

### Example 3: Team Synchronization

```bash
# Export your config
./scripts/manage-abbr.sh export json

# Share with team
cp ~/abbreviations-export.json /shared/team/

# Team members sync
# (They copy the file and merge it)
```

## Quick Reference Card

```
┌─────────────────────────────────────────────────┐
│         Abbreviation Manager Quick Ref          │
├─────────────────────────────────────────────────┤
│                                                 │
│  Claude Code:                                   │
│    /manage-abbreviations [command]              │
│                                                 │
│  Command Line:                                  │
│    ./scripts/manage-abbr.sh [command]           │
│                                                 │
│  Commands:                                      │
│    list              - Show all abbreviations   │
│    add [abbr] [exp]  - Add new abbreviation     │
│    remove [abbr]     - Remove abbreviation      │
│    search [pattern]  - Search abbreviations     │
│    export [format]   - Export (json/csv/md/txt) │
│                                                 │
│  Config:                                        │
│    ~/.claude/code-style-config.json             │
│                                                 │
│  Backups:                                       │
│    ~/.claude/backups/                           │
│                                                 │
└─────────────────────────────────────────────────┘
```

---

## Summary

The abbreviation management system provides:
- ✅ Easy addition/removal of abbreviations
- ✅ Team sharing capabilities
- ✅ Multiple access methods (CLI, Claude Code)
- ✅ Automatic backups
- ✅ Validation and safety checks
- ✅ Export/import functionality

This ensures your team maintains consistent, descriptive variable naming across all projects!
