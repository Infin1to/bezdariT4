FROM registry.cookcloud.ru/go1-hackathon-remote-stage/go1-sim@sha256:c79ddbece6cc7d00f114a9a9a09be0bae061ebb35ca722bcbe51bf75fce1b2e3

ENV PYTHONUNBUFFERED=1

COPY odometry_node.py /opt/bezdariT4/odometry_node.py
COPY entrypoint.sh /entrypoint.sh

RUN chmod 755 /entrypoint.sh \
    && chmod -R a+rX /opt/bezdariT4

WORKDIR /opt/bezdariT4

RUN bash -c 'source /opt/ros/humble/setup.bash \
    && source /home/ros/go1_ws/install/setup.bash \
    && python3 -c "import odometry_node"'

ENTRYPOINT ["/entrypoint.sh"]
