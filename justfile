defaul:
    just --list

publish-all-cicd-workers:
    just -f ./cicd-worker/justfile publish
    just -f ./node/cicd-worker/justfile publish
    just -f ./node/pnpm-cicd-worker/justfile publish
    just -f ./node/astro-cicd-worker/justfile publish
    just -f ./dotnet-sdk/cicd-worker/justfile publish
    just -f ./go/cicd-worker/justfile publish

publish-cn-all-cicd-workers:
    just -f ./cicd-worker/justfile publish-cn
    just -f ./node/cicd-worker/justfile publish-cn
    just -f ./node/pnpm-cicd-worker/justfile publish-cn
    just -f ./node/astro-cicd-worker/justfile publish-cn
    just -f ./dotnet-sdk/cicd-worker/justfile publish-cn
    just -f ./go/cicd-worker/justfile publish-cn
