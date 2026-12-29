R=~/Dev/amiga_replacement_project/denise/decap/sim/regress/$1; export PS=$2 PE=$3 PROBE=$4
./replay denise.txt pins.txt $R/sched.hex $R/marks.hex $R/mouse.hex $(cut -d' ' -f1 $R/info.txt) 2>&1 >/dev/null
