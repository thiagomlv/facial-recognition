FROM ubuntu:noble

CMD ["/bin/bash"]

ENV DEBIAN_FRONTEND=nointeractive

RUN apt-get update && \
    apt-get install -y nano gedit && \
    rm -rf /var/lib/apt/lists/*

RUN echo "export TERM=xterm-256color" >> /root/.bashrc && \
    echo "export force_color_prompt=yes " >> /root/.bashrc

WORKDIR /root/src