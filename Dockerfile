FROM node:26-slim@sha256:abe7e5a82b61a8ef67b315b85497c9e65173387ccf2f4a029248184b8e020be5 AS builder

ARG ENV=production
ARG HUGO_VERSION=0.125.3
ARG BASE_URL=https://www.ivpn.net
ARG API_URL=https://api.ivpn.net
ARG PAYPAL_CLIENT_ID=Ae94bviH2d45LcrM1nnnUcIDuJNb2NZgR_-3GKoJS1krkkNiInSl9V-SHMLvpPd1V8P9-yDRNoWBWK44

WORKDIR /opt/build

# Install Hugo and cleanup (detect arch for arm64/amd64 compatibility)
RUN ARCH=$(dpkg --print-architecture) \
    && apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && curl -L https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-${ARCH}.deb -o /tmp/hugo.deb \
    && dpkg -i /tmp/hugo.deb \
    && rm /tmp/hugo.deb \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install dependencies (cached layer for faster rebuilds)
COPY ./src/themes/ivpn-v3/package.json ./src/themes/ivpn-v3/package-lock.json ./src/themes/ivpn-v3/
RUN cd ./src/themes/ivpn-v3/ && npm ci

# Copy source and build assets
COPY ./src ./src
RUN ENV_FILE=./src/themes/ivpn-v3/.env.${ENV} \
    && KEEP=$(grep -E '^VITE_APP_ALTCHA_' "$ENV_FILE" || true) \
    && echo "VITE_APP_WEBAPI_URL=${BASE_URL}\nVITE_APP_API_URL=${API_URL}\nVITE_APP_PAYPAL_CLIENT_ID=${PAYPAL_CLIENT_ID}\n" > "$ENV_FILE" \
    && echo "$KEEP" >> "$ENV_FILE" \
    && echo "Environment: $ENV\nBase URL: ${BASE_URL}\nAPI URL: ${API_URL}\nPayPal Client ID: ${PAYPAL_CLIENT_ID}\n" \
    && cd ./src/themes/ivpn-v3/ && npm run $ENV

# Generate mobile app pages
RUN sed -E \
        -e 's/^layout:(.*)$/layout: mobile-app/' \
        -e 's/^url:(.*)$/url: \/en\/privacy-mobile-app\//' \
        -e 's/^canonical:(.*)$/canonical: \/en\/privacy\//' \
        ./src/content/en/pages/privacy-policy.md > ./src/content/en/pages/privacy-policy-mobile.md \
    && sed -E \
        -e 's/^layout:(.*)$/layout: mobile-app/' \
        -e 's/^url:(.*)$/url: \/en\/tos-mobile-app\//' \
        -e 's/^canonical:(.*)$/canonical: \/en\/tos\//' \
        ./src/content/en/pages/terms-of-service.md > ./src/content/en/pages/terms-of-service-mobile.md \
    && sed -E \
        -e 's/^layout:(.*)$/layout: mobile-app/' \
        -e 's/^url:(.*)$/url: \/es\/privacy-mobile-app\//' \
        -e 's/^canonical:(.*)$/canonical: \/es\/privacy\//' \
        ./src/content/es/pages/privacy-policy.md > ./src/content/es/pages/privacy-policy-mobile.md \
    && sed -E \
        -e 's/^layout:(.*)$/layout: mobile-app/' \
        -e 's/^url:(.*)$/url: \/es\/tos-mobile-app\//' \
        -e 's/^canonical:(.*)$/canonical: \/es\/tos\//' \
        ./src/content/es/pages/terms-of-service.md > ./src/content/es/pages/terms-of-service-mobile.md

# Build Hugo site
RUN hugo -s ./src -b ${BASE_URL} --environment $ENV -d /opt/build/public

FROM nginx:1.30-alpine-slim@sha256:e9eaa7298465eab06d618c51556fdcf3fb5061f9ff40bd28ee898fbd7ee7f900

# Pull in Alpine security fixes published after the pinned base image was built
RUN apk upgrade --no-cache

COPY ./nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /opt/build/public /var/www/static
