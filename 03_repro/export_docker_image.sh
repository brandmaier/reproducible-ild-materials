#!/bin/bash
docker tag 3_repro:latest 3_repro:1.0
docker save 3_repro:1.0 | gzip > 03_repro-1.0-linux-amd64.tar.gz
