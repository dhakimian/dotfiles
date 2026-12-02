#!/bin/bash

dbext_connstring_file=`mktemp`
while read -r with_schema database; do
	secref_prefix="op://Employee/$database"
	echo -n "let g:dbext_default_profile_${database%_prod} = 'type=MYSQL:host={{ $secref_prefix/server }}"
	if [ $with_schema -eq 1 ]; then echo -n ":dbname={{ $secref_prefix/database }}"; fi
	echo -n ":user={{ $secref_prefix/username }}"
	echo ":passwd={{ $secref_prefix/password }}'"
done < ~/.vim/databases > $dbext_connstring_file
op inject -f -i $dbext_connstring_file -o $dbext_connstring_file
