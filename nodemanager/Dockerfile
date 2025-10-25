FROM annatr/hadoop-3.3.6-base

MAINTAINER Ivan Ermilov <ivan.s.ermilov@gmail.com>

HEALTHCHECK CMD curl -f http://localhost:8042/ || exit 1

COPY run.sh /run.sh
RUN chmod +x /run.sh

EXPOSE 8042

CMD ["/run.sh"]
