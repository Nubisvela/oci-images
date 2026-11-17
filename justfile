defaul:
    just --list

publish-all:
    just -f ./cicd-worker/justfile publish
    just -f ./node/cicd-worker/justfile publish
    just -f ./node/pnpm-cicd-worker/justfile publish
    just -f ./node/astro-cicd-worker/justfile publish
    just -f ./dotnet-sdk/cicd-worker/justfile publish
    just -f ./go/cicd-worker/justfile publish
    just -f ./go/go/justfile publish
    just -f ./go/govips/justfile publish

publish-all-cn:
    just -f ./cicd-worker/justfile publish-cn
    just -f ./node/cicd-worker/justfile publish-cn
    just -f ./node/pnpm-cicd-worker/justfile publish-cn
    just -f ./node/astro-cicd-worker/justfile publish-cn
    just -f ./dotnet-sdk/cicd-worker/justfile publish-cn
    just -f ./go/cicd-worker/justfile publish-cn
    just -f ./go/go/justfile publish-cn
    just -f ./go/govips/justfile publish-cn
