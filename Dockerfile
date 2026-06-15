FROM zephyrprojectrtos/zephyr-build:main

ADD --chmod=755 https://files.nordicsemi.com/artifactory/swtools/external/nrfutil/executables/x86_64-unknown-linux-gnu/nrfutil /usr/local/bin/nrfutil

ENV ACCEPT_JLINK_LICENSE=1
RUN nrfutil install completion device toolchain-manager

COPY JLink_Linux_V924a_x86_64.deb /jlink.deb
#RUN curl -d "accept_license_agreement=accepted&submit=Download+software" https://www.segger.com/downloads/jlink/JLink_Linux_V924a_x86_64.deb -o /jlink.deb


RUN sudo ln -s /bin/true /usr/bin/udevadm &&\
    sudo apt-get update &&\
    sudo apt-get install -y /jlink.deb &&\
    sudo rm -rf /var/lib/apt/lists/* &&\
    sudo rm /usr/bin/udevadm


ENTRYPOINT ["/bin/bash"]