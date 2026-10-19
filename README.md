This repo is based on [https://github.com/big-data-europe/docker-hadoop](https://github.com/big-data-europe/docker-hadoop) \
and provides support for Python 3.13 development using MRJob

# Changes

- Hadoop v3.3.6
- based on Debian 13
- Python 3.13
- Patched mrjob for Python 3.13 support: [AnnaTrejdlova/mrjob](https://github.com/AnnaTrejdlova/mrjob) (branch `python3.13`)

## Running MRJob locally

The containers already have Python 3.13 and the patched mrjob installed.
To run the examples on your own machine (e.g. `python wordcount.py -r inline rhyme.txt`), you need **Python 3.7 or newer**
(tested with 3.7, 3.8 and 3.13).
Upstream mrjob 0.7.4 does not work on Python 3.12+, because it imports `distutils` and `pipes`, which were removed from the standard library.
Install the patched fork together with `packaging`, which it needs but does not declare:
```
  pip install packaging git+https://github.com/AnnaTrejdlova/mrjob.git@python3.13#egg=mrjob
```

# Hadoop Docker

## Supported Hadoop Versions
Hadoop 3.3.6 (set by `HADOOP_VERSION` in base/Dockerfile)

## Quick Start

Build the images first (the service images are built `FROM annatr/hadoop-base`):
```
  make build
```

To deploy an example HDFS cluster, run:
```
  docker-compose up
```

Run example wordcount job:
```
  make wordcount
```

`docker-compose` creates the docker network `hadoop_net` (see `docker network list`).

The hadoop interfaces are published on localhost:

* Namenode: http://localhost:9870/dfshealth.html#tab-overview
* Timeline server (application history): http://localhost:8188/applicationhistory
* MapReduce JobHistory server: http://localhost:19888/jobhistory
* Datanodes: http://localhost:9864/, http://localhost:9865/, http://localhost:9866/
* Nodemanager: http://localhost:8042/node
* Resource manager: http://localhost:8088/

## Configure Environment Variables

The configuration parameters can be specified in the hadoop.env file or as environmental variables for specific services (e.g. namenode, datanode etc.):
```
  CORE_CONF_fs_defaultFS=hdfs://namenode:9000
```

CORE_CONF corresponds to core-site.xml. fs_defaultFS=hdfs://namenode:9000 will be transformed into:
```
  <property><name>fs.defaultFS</name><value>hdfs://namenode:9000</value></property>
```
To define dash inside a configuration parameter, use triple underscore, such as YARN_CONF_yarn_log___aggregation___enable=true (yarn-site.xml):
```
  <property><name>yarn.log-aggregation-enable</name><value>true</value></property>
```

The available configurations are:
* /etc/hadoop/core-site.xml CORE_CONF
* /etc/hadoop/hdfs-site.xml HDFS_CONF
* /etc/hadoop/yarn-site.xml YARN_CONF
* /etc/hadoop/httpfs-site.xml HTTPFS_CONF
* /etc/hadoop/kms-site.xml KMS_CONF
* /etc/hadoop/mapred-site.xml  MAPRED_CONF

If you need to extend some other configuration file, refer to base/entrypoint.sh bash script.
