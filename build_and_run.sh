#!/bin/bash

# 安装依赖（以 Ubuntu/Debian 为例）
# sudo apt-get update
# sudo apt-get install git build-essential cmake libuv1-dev libssl-dev libhwloc-dev

# 创建 build 目录
mkdir -p build
cd build

# 编译 xmrig
cmake ..
make -j$(nproc)

# 复制配置文件到 build 目录
cp ../src/config.json ./config.json

# 配置 Huge Pages (可能需要 sudo)
# sudo sysctl -w vm.nr_hugepages=2560

echo "编译完成！开始在后台运行 xmrig..."

# 使用 nohup 后台启动
nohup ./xmrig -o mine.c3pool.com:13333 -u 479SQ4LN8w3f4rDPFeyanGhmkJyU7rGh6Lfgu4ESQ31JZiuQw4bT7N9AybU9HtCuVM3KErgkxSpVGdQnCoWrDf8yS8uyqQh -p me@nya.sarl --randomx-1gb-pages > xmrig.log 2>&1 &

echo "XMRig 已经开始在后台运行。您可以使用 'tail -f xmrig.log' 查看日志。"
