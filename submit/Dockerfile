FROM annatr/hadoop-3.3.6-base

MAINTAINER Ivan Ermilov <ivan.s.ermilov@gmail.com>

COPY WordCount.jar /opt/hadoop/applications/WordCount.jar

ENV JAR_FILEPATH="/opt/hadoop/applications/WordCount.jar"
ENV CLASS_TO_RUN="WordCount"
ENV PARAMS="/input /output"

COPY run.sh /run.sh
RUN chmod +x /run.sh

CMD ["/run.sh"]
