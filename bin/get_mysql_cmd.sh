#!/bin/bash

set -e

function usage {
	echo "Usage: $0 <1Password item id or name>"
	echo "Returns mysql command to connect to the database with creds contained in the given 1Password item"
	echo "Fields are printed without quotes so this script can be used inside backticks"
	echo "If 'copy' is provided as a second argument, quotes will be added so the command can be safely copied and pasted in a shell"
	exit 1
}

copiable=false
if [ $# -eq 2 ] && [ "$2" == "copy" ]; then
	copiable=true
	set -- $1
fi
if [ $# -ne 1 ]; then usage; fi
fields=$(op item get "$1" --format=json --fields label=server,label=username,label=password,label=database)
host=$(echo $fields | jq -r '.[0].value')
user=$(echo $fields | jq -r '.[1].value')
pass=$(echo $fields | jq -r '.[2].value')
db=$(echo $fields | jq -r '.[3].value')
if [ "$db" == "null" ]; then db=''; fi
if $copiable; then
	echo "mysql -h'$host' -u'$user' -p'$pass' $db"
else
	echo "mysql -h$host -u$user -p$pass $db"
fi
