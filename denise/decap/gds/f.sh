cd "$(dirname "$0")"; python3 lg.py agnus.txt "$@" | sed 's/ if PH1#178/ @1/g;s/ if PH2#213/ @2/g' | cut -c1-${W:-420}
