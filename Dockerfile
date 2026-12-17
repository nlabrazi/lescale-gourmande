# syntax=docker/dockerfile:1
ARG NODE_IMAGE=node:26-bookworm-slim

FROM ${NODE_IMAGE} AS base
WORKDIR /app
RUN chown node:node /app

USER node

COPY --chown=node:node package*.json .npmrc ./
RUN --mount=type=secret,id=npmrc,target=/home/node/.npmrc,uid=1000,gid=1000,mode=0400,required=true npm ci

COPY --chown=node:node . .

FROM base AS builder
ENV NODE_ENV=production
RUN npm run build

FROM ${NODE_IMAGE} AS runner
WORKDIR /app
RUN chown node:node /app

ENV NODE_ENV=production
ENV NITRO_HOST=0.0.0.0
ENV NITRO_PORT=3000
ENV PORT=3000

COPY --from=builder --chown=node:node /app/.output ./.output
COPY --from=builder --chown=node:node /app/package*.json ./

USER node

EXPOSE 3000

CMD ["node", ".output/server/index.mjs"]
