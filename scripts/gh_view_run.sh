#!/bin/bash

base=$(basename `pwd`)

i=$(gh api "/repos/Velocidex/$base/actions/runs?per_page=1&status=failure" | jq .workflow_runs[0].id)

echo $i

# gh run view $i --log | less
gh run view $i --log-failed | moor
