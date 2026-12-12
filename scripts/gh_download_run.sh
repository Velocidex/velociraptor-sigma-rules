#!/bin/bash

repo_name=$(basename `pwd`)

i=$(gh api /repos/Velocidex/$repo_name/actions/runs?per_page=10  | jq 'limit(1; .workflow_runs[] | select (.name | contains("Sigma Rules Test")) | .id )')

echo $i

rm -rf tests/testcases && gh run download -n artifact -D tests/testcases $i
