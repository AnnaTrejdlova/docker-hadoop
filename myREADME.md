## Build the images and start the cluster
```bash
cd base
docker build -t annatr/hadoop-base:latest -t annatr/hadoop-base:3.3.6-debian13 -t annatr/hadoop-base:3.3.6 .
docker run -it annatr/hadoop-base:latest /bin/bash
docker push --all-tags annatr/hadoop-base
cd ..
docker-compose up -d --build
```

Or build all images with make (child images are built `FROM annatr/hadoop-base:$(IMAGE_TAG)`):
```bash
make build
make build IMAGE_TAG=3.3.6
```

## Examples
`examples/` holds MRJob scripts grouped by topic, each next to its input data:

| folder | scripts | input |
|---|---|---|
| `words/` | `wordcount.py`, `unique_words.py` | `words.txt`, `rhyme.txt` (expected wordcount: `rhyme_wordcount.txt`) |
| `numbers/` | `max_value.py`, `num_rows.py`, `numbercount.py`, `NumberCount.java` | `numbers.txt`, `numbers_repeated.txt` |
| `average/` | `avg.py` | `avg_data.txt` |
| `pagerank/` | `pagerank.py` | `graph.txt` |

## Run an MRJob example on the cluster
volumes: `./examples:/usr/local/examples` mirrors the examples folder in the namenode
```bash
docker exec -it namenode bash
```

```bash
cd /usr/local/examples/words
ls
hadoop fs -mkdir -p /input
hadoop fs -put -f rhyme.txt /input/
python3 wordcount.py -r hadoop hdfs://namenode:9000/input/rhyme.txt > vystup.txt
cat vystup.txt
```

Finished jobs are listed in the JobHistory server: http://localhost:19888/jobhistory

## Put a file into Hadoop HDFS
volumes: `./data:/usr/local/data` mirrors data folder in the namenode
now just put the data into HDFS
```bash
docker exec -it namenode bash
cd /usr/local/data/
ls
hadoop fs -ls /
hadoop fs -mkdir -p /input
hadoop fs -put *.csv /input/
```

## Run local mrjob
```bash
cd examples/pagerank
python pagerank.py -r inline graph.txt > vystup.txt
```

## Gotchas
python and mrjob need to be installed where the tasks run (the nodemanager), not just on the namenode.
The base image installs them, so every container built from it has them.
