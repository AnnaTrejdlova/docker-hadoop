DOCKER_NETWORK = hadoop_net
ENV_FILE = hadoop.env
IMAGE_TAG = latest
BUILD_ARGS = --build-arg BASE_TAG=$(IMAGE_TAG)
build:
	docker build -t annatr/hadoop-base:$(IMAGE_TAG) ./base
	docker build $(BUILD_ARGS) -t annatr/hadoop-namenode:$(IMAGE_TAG) ./namenode
	docker build $(BUILD_ARGS) -t annatr/hadoop-datanode:$(IMAGE_TAG) ./datanode
	docker build $(BUILD_ARGS) -t annatr/hadoop-resourcemanager:$(IMAGE_TAG) ./resourcemanager
	docker build $(BUILD_ARGS) -t annatr/hadoop-nodemanager:$(IMAGE_TAG) ./nodemanager
	docker build $(BUILD_ARGS) -t annatr/hadoop-historyserver:$(IMAGE_TAG) ./historyserver
	docker build $(BUILD_ARGS) -t annatr/hadoop-submit:$(IMAGE_TAG) ./submit

wordcount:
	docker build $(BUILD_ARGS) -t annatr/hadoop-submit:$(IMAGE_TAG) ./submit
	docker run --network ${DOCKER_NETWORK} --env-file ${ENV_FILE} annatr/hadoop-base:$(IMAGE_TAG) hdfs dfs -mkdir -p /input/
	docker run --network ${DOCKER_NETWORK} --env-file ${ENV_FILE} annatr/hadoop-base:$(IMAGE_TAG) hdfs dfs -copyFromLocal -f /opt/hadoop/README.txt /input/
	docker run --network ${DOCKER_NETWORK} --env-file ${ENV_FILE} annatr/hadoop-submit:$(IMAGE_TAG)
	docker run --network ${DOCKER_NETWORK} --env-file ${ENV_FILE} annatr/hadoop-base:$(IMAGE_TAG) hdfs dfs -cat /output/*
	docker run --network ${DOCKER_NETWORK} --env-file ${ENV_FILE} annatr/hadoop-base:$(IMAGE_TAG) hdfs dfs -rm -r /output
	docker run --network ${DOCKER_NETWORK} --env-file ${ENV_FILE} annatr/hadoop-base:$(IMAGE_TAG) hdfs dfs -rm -r /input
