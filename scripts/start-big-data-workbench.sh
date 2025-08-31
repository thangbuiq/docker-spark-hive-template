#!/bin/bash

# --- Check docker installation ---
if ! [ -x "$(command -v docker)" ]; then
  echo 'Error: docker is not installed.' >&2
  exit 1
fi

# --- Start Big Data Workbench ---
docker compose -f docker-compose.yaml up --detach
docker exec hive-metastore-postgresql psql -U hive -d metastore -c "\dt"

# --- Show URLs ---
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS
  CLUSTER_IP=$(ifconfig | grep "inet " | grep -v 127.0.0.1 | head -1 | awk '{print $2}')
else
  # Linux
  CLUSTER_IP=$(ip route get 1 | awk '{print $NF;exit}')
fi
# Get ports from running containers
NAMENODE_PORT=$(docker port namenode 9870/tcp 2>/dev/null | cut -d: -f2)
DATANODE_PORT=$(docker port datanode 9864/tcp 2>/dev/null | cut -d: -f2)
SPARK_MASTER_PORT=$(docker port spark-master 8080/tcp 2>/dev/null | cut -d: -f2)
SPARK_NOTEBOOK_PORT=$(docker port spark-notebook 8888/tcp 2>/dev/null | cut -d: -f2)
HUE_PORT=$(docker port hue 8888/tcp 2>/dev/null | cut -d: -f2)

# Display URLs with auto-detected ports
echo "Big Data Workbench is running. Access the services at:"
echo "* Namenode: http://${CLUSTER_IP}:${NAMENODE_PORT:-50070} / http://localhost:${NAMENODE_PORT:-50070}"
echo "* Datanode: http://${CLUSTER_IP}:${DATANODE_PORT:-50075} / http://localhost:${DATANODE_PORT:-50075}"
echo "* Spark-master: http://${CLUSTER_IP}:${SPARK_MASTER_PORT:-8080} / http://localhost:${SPARK_MASTER_PORT:-8080}"
echo "* Spark-notebook: http://${CLUSTER_IP}:${SPARK_NOTEBOOK_PORT:-8888} / http://localhost:${SPARK_NOTEBOOK_PORT:-8888}"
echo "* Hue (HDFS Filebrowser): http://${CLUSTER_IP}:${HUE_PORT:-8088}/home / http://localhost:${HUE_PORT:-8088}/home"
