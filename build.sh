#!/bin/sh

export DEBIAN_FRONTEND=noninteractive && \
echo 'debconf debconf/frontend select Noninteractive' | sudo debconf-set-selections
sudo apt-get update && \
sudo apt-get install -yq --no-install-recommends git python3-venv vice && \
git clone -b V2.19 https://github.com/cc65/cc65 && \
cd cc65 && make && sudo PREFIX=/usr/local make install && cd .. && \
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt && \
PATH="$PWD/.venv/bin:$PATH" make -B freq.h && git diff --exit-code freq.h && \
make
