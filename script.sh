DIR="$PWD"

if [ ! -d jre ]; then
    cd "$DIR"
    mkdir jre
    cd jre
    curl -L -o jre.tar.gz "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_x64_linux_hotspot_25.0.5.1_2.tar.gz"
    tar -xzf jre.tar.gz --strip-components=1
    rm jre.tar.gz
fi

JAVA="$DIR/jre/bin/java"

if [ ! -d server ]; then
    cd "$DIR"
    mkdir server
    cd server
    curl -L -o server.jar https://meta.fabricmc.net/v2/versions/loader/1.21.11/0.20.1/1.1.2/server/jar
    
    cd "$DIR/server"
    mkdir mods
    cd mods
    curl -L -O "https://cdn.modrinth.com/data/P7dR8mSH/versions/aBAd8A8F/fabric-api-0.141.7%2B1.21.11.jar"
    curl -L -O "https://cdn.modrinth.com/data/wt23fpWX/versions/9ig2SGA7/herobot-1.21.11-1.4.3%2Bv260315.jar"
    curl -L -O "https://cdn.modrinth.com/data/YlKdE5VK/versions/Q6HJHAvx/ViaFabric-0.4.22%2B196-1.14-1.21.jar"
    
    cd "$DIR/server"
    mkdir world
    cd world
    unzip "$HOME/Downloads/*Theobald*.zip"

    cd "$DIR/server"
    echo "eula=true" >> eula.txt
    echo "difficulty=hard" >> server.properties
fi

cd "$DIR/server"
"$JAVA" -Xmx1G -jar server.jar nogui