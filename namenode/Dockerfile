ARG BASE_TAG=latest
FROM annatr/hadoop-base:${BASE_TAG}

HEALTHCHECK CMD curl -f http://localhost:9870/ || exit 1

ENV HDFS_CONF_dfs_namenode_name_dir=file:///hadoop/dfs/name
RUN mkdir -p /hadoop/dfs/name
VOLUME /hadoop/dfs/name

COPY run.sh /run.sh
RUN chmod +x /run.sh

EXPOSE 9870

CMD ["/run.sh"]
