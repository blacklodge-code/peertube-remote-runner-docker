# README

This is a WIP!

Working:

- Base remote runner from NPM
- Whisper Model
- CPU Encoding

To-Dos:

- GPU Encoding (Intel Arc)

## Building

Build the image using docker compose

    docker compose build

## Running

Copy the .env.EXAMPLE file to .env and edit to your needs

    cp .env.EXAMPLE .env
    vim .env

Run it.

    docker compose up -d

## Thank you!

Thank you to the following projects for getting me started.

https://codeberg.org/locked-fg/peertube-remote-runner

https://github.com/lrutjens/peertube-runner-docker
