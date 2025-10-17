#!/bin/bash

# Quick abbreviation management script
# Provides command-line interface for managing abbreviations

CONFIG_FILE="$HOME/.claude/code-style-config.json"
BACKUP_DIR="$HOME/.claude/backups"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Ensure config exists
if [ ! -f "$CONFIG_FILE" ]; then
    echo -e "${RED}❌ Config file not found: $CONFIG_FILE${NC}"
    echo "Please install the Code Style Enforcer first."
    exit 1
fi

# Ensure backup directory exists
mkdir -p "$BACKUP_DIR"

# Backup function
backup_config() {
    local timestamp=$(date +%Y%m%d_%H%M%S)
    cp "$CONFIG_FILE" "$BACKUP_DIR/code-style-config.json.backup.$timestamp"
    echo -e "${BLUE}💾 Backup created${NC}"
}

# List abbreviations
list_abbr() {
    echo -e "${BLUE}Current Abbreviations:${NC}"
    echo ""

    # Extract and format abbreviations
    python3 -c "
import json, sys
with open('$CONFIG_FILE') as f:
    config = json.load(f)
    abbrs = config.get('commonAbbreviationsToExpand', {})

    if not abbrs:
        print('${YELLOW}No abbreviations configured${NC}')
        sys.exit(0)

    print('Abbreviation → Full Name')
    print('─' * 40)
    for abbr, expansion in sorted(abbrs.items()):
        print(f'{abbr:<15} → {expansion}')

    print('')
    print(f'${GREEN}Total: {len(abbrs)} abbreviations${NC}')
"
}

# Add abbreviation
add_abbr() {
    local abbr="$1"
    local expansion="$2"

    if [ -z "$abbr" ] || [ -z "$expansion" ]; then
        echo -e "${RED}❌ Usage: $0 add <abbreviation> <expansion>${NC}"
        echo "Example: $0 add acct account"
        exit 1
    fi

    # Validate abbreviation format
    if ! [[ "$abbr" =~ ^[a-z0-9]+$ ]]; then
        echo -e "${RED}❌ Invalid abbreviation format${NC}"
        echo "Abbreviations should be lowercase alphanumeric only"
        exit 1
    fi

    # Backup before modifying
    backup_config

    # Add abbreviation using Python
    python3 -c "
import json
with open('$CONFIG_FILE', 'r') as f:
    config = json.load(f)

if 'commonAbbreviationsToExpand' not in config:
    config['commonAbbreviationsToExpand'] = {}

abbrs = config['commonAbbreviationsToExpand']

if '$abbr' in abbrs:
    print('${YELLOW}⚠️  Abbreviation \"$abbr\" already exists: ${NC}' + abbrs['$abbr'])
    print('${YELLOW}Updating to: $expansion${NC}')

abbrs['$abbr'] = '$expansion'

with open('$CONFIG_FILE', 'w') as f:
    json.dump(config, f, indent=2)

print('${GREEN}✅ Added: $abbr → $expansion${NC}')
print(f'Total abbreviations: {len(abbrs)}')
"
}

# Remove abbreviation
remove_abbr() {
    local abbr="$1"

    if [ -z "$abbr" ]; then
        echo -e "${RED}❌ Usage: $0 remove <abbreviation>${NC}"
        echo "Example: $0 remove acct"
        exit 1
    fi

    # Backup before modifying
    backup_config

    # Remove abbreviation using Python
    python3 -c "
import json, sys
with open('$CONFIG_FILE', 'r') as f:
    config = json.load(f)

if 'commonAbbreviationsToExpand' not in config:
    print('${RED}❌ No abbreviations configured${NC}')
    sys.exit(1)

abbrs = config['commonAbbreviationsToExpand']

if '$abbr' not in abbrs:
    print('${RED}❌ Abbreviation \"$abbr\" not found${NC}')
    sys.exit(1)

removed = abbrs.pop('$abbr')
print(f'${GREEN}✅ Removed: $abbr → {removed}${NC}')

with open('$CONFIG_FILE', 'w') as f:
    json.dump(config, f, indent=2)

print(f'Remaining abbreviations: {len(abbrs)}')
"
}

# Search abbreviations
search_abbr() {
    local pattern="$1"

    if [ -z "$pattern" ]; then
        echo -e "${RED}❌ Usage: $0 search <pattern>${NC}"
        echo "Example: $0 search user"
        exit 1
    fi

    echo -e "${BLUE}Searching for: \"$pattern\"${NC}"
    echo ""

    python3 -c "
import json
with open('$CONFIG_FILE') as f:
    config = json.load(f)
    abbrs = config.get('commonAbbreviationsToExpand', {})

    pattern = '$pattern'.lower()
    matches = {k: v for k, v in abbrs.items()
               if pattern in k.lower() or pattern in v.lower()}

    if not matches:
        print('${YELLOW}No matches found${NC}')
        exit(0)

    print('Abbreviation → Full Name')
    print('─' * 40)
    for abbr, expansion in sorted(matches.items()):
        print(f'{abbr:<15} → {expansion}')

    print('')
    print(f'${GREEN}Found: {len(matches)} matches${NC}')
"
}

# Export abbreviations
export_abbr() {
    local format="${1:-json}"
    local output_file="$HOME/abbreviations-export.$format"

    case "$format" in
        json)
            python3 -c "
import json
with open('$CONFIG_FILE') as f:
    config = json.load(f)
    abbrs = config.get('commonAbbreviationsToExpand', {})

with open('$output_file', 'w') as f:
    json.dump({'commonAbbreviationsToExpand': abbrs}, f, indent=2)
"
            ;;
        csv)
            python3 -c "
import json, csv
with open('$CONFIG_FILE') as f:
    config = json.load(f)
    abbrs = config.get('commonAbbreviationsToExpand', {})

with open('$output_file', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['abbreviation', 'expansion'])
    for abbr, expansion in sorted(abbrs.items()):
        writer.writerow([abbr, expansion])
"
            ;;
        md|markdown)
            python3 -c "
import json
with open('$CONFIG_FILE') as f:
    config = json.load(f)
    abbrs = config.get('commonAbbreviationsToExpand', {})

with open('$output_file', 'w') as f:
    f.write('| Abbreviation | Full Name |\n')
    f.write('|--------------|-----------|\\n')
    for abbr, expansion in sorted(abbrs.items()):
        f.write(f'| {abbr} | {expansion} |\\n')
"
            ;;
        txt|text)
            python3 -c "
import json
with open('$CONFIG_FILE') as f:
    config = json.load(f)
    abbrs = config.get('commonAbbreviationsToExpand', {})

with open('$output_file', 'w') as f:
    for abbr, expansion in sorted(abbrs.items()):
        f.write(f'{abbr} = {expansion}\\n')
"
            ;;
        *)
            echo -e "${RED}❌ Invalid format: $format${NC}"
            echo "Supported formats: json, csv, md, txt"
            exit 1
            ;;
    esac

    echo -e "${GREEN}✅ Exported to: $output_file${NC}"
}

# Show help
show_help() {
    echo "Code Style Abbreviation Manager"
    echo ""
    echo "Usage: $0 <command> [arguments]"
    echo ""
    echo "Commands:"
    echo "  list                          List all abbreviations"
    echo "  add <abbr> <expansion>        Add new abbreviation"
    echo "  remove <abbr>                 Remove abbreviation"
    echo "  search <pattern>              Search abbreviations"
    echo "  export [format]               Export abbreviations (json,csv,md,txt)"
    echo "  help                          Show this help"
    echo ""
    echo "Examples:"
    echo "  $0 list"
    echo "  $0 add acct account"
    echo "  $0 remove temp"
    echo "  $0 search user"
    echo "  $0 export csv"
    echo ""
    echo "Configuration: $CONFIG_FILE"
    echo "Backups: $BACKUP_DIR"
}

# Main command dispatcher
case "${1:-help}" in
    list|ls)
        list_abbr
        ;;
    add)
        add_abbr "$2" "$3"
        ;;
    remove|rm|delete)
        remove_abbr "$2"
        ;;
    search|find)
        search_abbr "$2"
        ;;
    export)
        export_abbr "$2"
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        echo -e "${RED}❌ Unknown command: $1${NC}"
        echo ""
        show_help
        exit 1
        ;;
esac
