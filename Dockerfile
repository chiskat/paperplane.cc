FROM chiskat/baseline-node24-puppeteer:2026.6.8

WORKDIR /paperplane.cc
EXPOSE 3000

ENV NODE_ENV=production
ENV DO_NOT_TRACK=1
ENV PORT=3000
ENV HOSTNAME=0.0.0.0
ENV TZ=Asia/Shanghai

COPY . ./

CMD ["node", "--env-file-if-exists=.env", "--env-file-if-exists=.env.local", "--env-file-if-exists=.env.production", "--env-file-if-exists=.env.production.local", "server.js"]
