FROM node:25-alpine

ENTRYPOINT ["/usr/local/bin/yaml-language-server"]

# NOTE: need for `--clientProcessId=1` see https://github.com/denoland/deno/issues/22012
CMD ["--stdio", "--clientProcessId=1"]

RUN npm install -g yaml-language-server

# run as unprivileged user
USER 1000:1000

