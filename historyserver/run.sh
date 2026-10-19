#!/bin/bash

$HADOOP_HOME/bin/mapred --config $HADOOP_CONF_DIR --daemon start historyserver

exec $HADOOP_HOME/bin/yarn --config $HADOOP_CONF_DIR timelineserver
