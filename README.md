# Docker Spark Hive Template

This template is used for project with Apache Spark with HDFS and Hive Metastore.

## Prerequisites

- Install Docker: https://docs.docker.com/get-docker/
- Install Docker Compose: https://docs.docker.com/compose/install/

## Start local big data platform/workbench with Docker

Before starting the next command, check that the previous service is running correctly (with docker logs servicename).

To start an HDFS/Spark Workbench with Hive support, run:

```bash
bash ./scripts/start-big-data-workbench.sh
```

Or manually start the services with `docker compose`:

```bash
docker compose -f docker-compose.yaml up --detach
```

Then check the hive-metastore-postgresql is running properly:

```bash
docker exec -it hive-metastore-postgresql psql -U hive -d metastore -c "\dt"
```

Interfaces:
* Namenode: http://localhost:50070
* Datanode: http://localhost:50075
* Spark-master: http://localhost:8080
* Spark-notebook: http://localhost:8888
* Hue (SQL Editor, HDFS Filebrowser): http://localhost:8088/home

> [!NOTE]
> It may take a while to pull the docker images and start all services. Please be patient.
> - For the HUE, the default username/password is `jovyan/admin123` which is setup in the script `docker/hue-init.sh`. Change with care.
> - For the Spark-notebook, the default token is `easy` which is setup under the service at `docker-compose.yaml`. Change with care.
> - Original base docker image is from [big-data-europe](https://github.com/big-data-europe), but I have modified it to support the newer version with HUE support.

## Example data

You can refer to the `.ipynb` files at `notebooks` directory to see how to use the template.

There are some example data at `notebooks/data` directory, and the notebook `notebooks/merge_json.ipynb` shows how to merge the JSON files and init a Hive table on our cluster.