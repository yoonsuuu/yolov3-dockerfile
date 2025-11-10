FROM ubuntu:22.04

RUN apt-get update && \
    apt-get install -y \
    build-essential \
    cmake \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/pjreddie/darknet.git

WORKDIR /darknet

RUN make

RUN wget https://data.pjreddie.com/files/yolov3.weights

RUN wget https://github.com/pjreddie/darknet/raw/master/data/dog.jpg -O data/dog.jpg

ENTRYPOINT ["/bin/bash", "-c", "wget -q -O input.jpg \"$1\" && ./darknet detect cfg/yolov3.cfg yolov3.weights input.jpg", "inline-script"]

CMD ["https://github.com/pjreddie/darknet/raw/master/data/dog.jpg"]