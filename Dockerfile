FROM node:26-alpine AS builder

WORKDIR /app

COPY . .
RUN --mount=type=secret,id=npmrc,target=/root/.npmrc,required=true npm ci
RUN npm run build


FROM node:26-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production
ENV NITRO_HOST=0.0.0.0
ENV NITRO_PORT=3000
ENV PORT=3000

COPY --from=builder --chown=node:node /app/.output ./.output
COPY --from=builder --chown=node:node /app/package*.json ./

USER node

EXPOSE 3000

CMD ["node", ".output/server/index.mjs"]
