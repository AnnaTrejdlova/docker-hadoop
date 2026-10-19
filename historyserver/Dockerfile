ARG BASE_TAG=latest
FROM annatr/hadoop-base:${BASE_TAG}

HEALTHCHECK CMD curl -f http://localhost:8188/ && curl -f http://localhost:19888/ || exit 1

ENV YARN_CONF_yarn_timeline___service_leveldb___timeline___store_path=/hadoop/yarn/timeline
RUN mkdir -p /hadoop/yarn/timeline
VOLUME /hadoop/yarn/timeline

COPY run.sh /run.sh
RUN chmod +x /run.sh

EXPOSE 8188 19888 10020

CMD ["/run.sh"]
