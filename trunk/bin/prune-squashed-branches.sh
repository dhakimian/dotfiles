#!/bin/bash

#remote_branches_prev=$(git branch -a | egrep '^\s*remotes/origin/')
#local_branches=$(git branch)
#git remote prune origin && git prune
#remote_branches_cur=$(git branch -a | egrep '^\s*remotes/origin/')
#while read -r local_branch; do echo $local_branch; fgrep $local_branch remote_branches || echo "  No remote found"; done < local_branches
#
#
#

prune_output=`mktemp`
git remote prune origin | tee $prune_output
# * [pruned] origin/ENVY-30573-extend-notification-service-with-email-channel
while read -r local_branch; do if fgrep -q "[pruned] origin/$local_branch" $prune_output; then echo "Pruning local branch '$local_branch' that was pruned upstream"; git branch -D $local_branch; fi; done < <(git branch | sed 's/^..//')
rm $prune_output
