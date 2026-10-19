ARG BASE_TAG=latest
FROM annatr/hadoop-base:${BASE_TAG}

HEALTHCHECK CMD curl -f http://localhost:8088/ || exit 1

COPY run.sh /run.sh
RUN chmod +x /run.sh

EXPOSE 8088

CMD ["/run.sh"]
