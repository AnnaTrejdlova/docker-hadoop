```bash
cd base
docker build -t annatr/hadoop-3.3.6-base:latest -t annatr/hadoop-3.3.6-base:debian13 .
docker run -it annatr/hadoop-3.3.6-base:latest /bin/bash
docker push --all-tags annatr/hadoop-3.3.6-base
cd ..
docker-compose up -d --build
```

```bash
docker cp data/wordcount.py namenode:/tmp/
docker cp data/data.txt namenode:/tmp/
docker exec -it namenode bash
```

```bash
cd tmp
ls
hadoop fs -mkdir -p /input
hadoop fs -put data.txt /input/
python3 wordcount.py -r hadoop hdfs://namenode:9000/input/data.txt > vystup.txt
cat vystup.txt
```

# Gotchas
python and mrjob need to be installed on datanodes, not just namenode
