#!/usr/bin/env bash

set -e

mkdir -p data/{grafana,loki,prometheus}

sudo chown -R 472:472 data/grafana
sudo chmod -R 755 data/grafana

sudo chmod -R 777 data/loki
sudo chmod -R 777 data/prometheus

echo "Setup completed."
echo "Next, run: containerlab deploy"