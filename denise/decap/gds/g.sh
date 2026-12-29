cd "$(dirname "$0")"; python3 lg.py denise.txt "$@" | grep -v -- '-> gates' | cut -c1-${W:-360}
