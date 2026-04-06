name=$(basename "$0")

if [ $# -lt 1 ]; then
	echo "Usage: $name searchfor[...searchfor]"
	echo "(You didn't tell me what you want to search for.)"
	exit 1
fi
search_args=$(echo "$*" | sed 's/ /|/g')
pattern="($search_args)"

egrep -i "$pattern" mydata.txt | awk -f display.awk


