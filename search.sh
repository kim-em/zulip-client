#!/bin/bash
# Search Zulip messages using FTS5 index
# Usage: ./search.sh "query" [--after YYYY-MM-DD] [--before YYYY-MM-DD] [--from sender]

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CORPUS_DIR="$HOME/projects/corpus"

exec python3 -c "
import sys
sys.path.insert(0, '$CORPUS_DIR/search/lib')
from search_common import create_search_parser, run_search_cli
from pathlib import Path

parser = create_search_parser('Zulip')
args = parser.parse_args()
sys.exit(run_search_cli(Path('$SCRIPT_DIR/search.db'), 'zulip', args))
" "$@"
