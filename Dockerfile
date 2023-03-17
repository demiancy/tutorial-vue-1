FROM node:18.15.0-slim

ARG USER=node
ARG USER_UID=$USER_UID
ARG USER_GID=$USER_GID

### NODE ###
RUN npm install -g npm
RUN npm update -g
RUN npm install -g @vue/cli
RUN npm install -g npm-check-updates

### SETUP CURRENT USER ###  
RUN useradd -m ${USER} --uid=${USER_UID} | chpasswd
RUN chpasswd ${USER}
USER ${USER_UID}:${USER_GID}
WORKDIR /home/node

CMD yarn dev