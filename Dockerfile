FROM eclipse-temurin:21-jre-jammy

LABEL maintainer="Fire-Pixel-Studio"
LABEL description="Minecraft Java 1.21.11 Server"

RUN apt-get update && apt-get install -y curl jq && rm -rf /var/lib/apt/lists/*

WORKDIR /server

ARG MC_VERSION=1.21.11

RUN MANIFEST_URL="https://launchermeta.mojang.com/mc/game/version_manifest_v2.json" && \
    VERSION_URL=$(curl -fsSL "${MANIFEST_URL}" | jq -r --arg v "${MC_VERSION}" '.versions[] | select(.id == $v) | .url') && \
    SERVER_JAR_URL=$(curl -fsSL "${VERSION_URL}" | jq -r '.downloads.server.url') && \
    curl -fsSL "${SERVER_JAR_URL}" -o server.jar

RUN echo "eula=true" > eula.txt

COPY server.properties ./

EXPOSE 25565

ENV JAVA_OPTS="-Xmx2G -Xms1G -XX:+UseG1GC -XX:+ParallelRefProcEnabled \
    -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions \
    -XX:+DisableExplicitGC -XX:+AlwaysPreTouch \
    -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 \
    -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 \
    -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 \
    -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 \
    -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 \
    -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1"

VOLUME ["/server/world", "/server/logs"]

CMD ["sh", "-c", "exec java ${JAVA_OPTS} -jar server.jar nogui"]
