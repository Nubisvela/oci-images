defaul:
    just --list

build-all-cicd-workers:
    just -f ./cicd-worker/justfile build
    just -f ./cicd-worker/justfile push

    just -f ./node/cicd-worker/justfile build
    just -f ./node/cicd-worker/justfile push

    just -f ./node/pnpm-cicd-worker/justfile build
    just -f ./node/pnpm-cicd-worker/justfile push

    just -f ./node/astro-cicd-worker/justfile build
    just -f ./node/astro-cicd-worker/justfile push

    just -f ./dotnet/cicd-worker/justfile build
    just -f ./dotnet/cicd-worker/justfile push

    just -f ./go/cicd-worker/justfile build
    just -f ./go/cicd-worker/justfile push
