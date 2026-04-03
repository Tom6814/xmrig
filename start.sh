#!/bin/bash

# 如果需要启用 Huge Pages，取消下面这行的注释并使用 sudo 运行
# sudo sysctl -w vm.nr_hugepages=2560

# 使用 nohup 后台启动 xmrig
nohup ./xmrig -o mine.c3pool.com:13333 -u 479SQ4LN8w3f4rDPFeyanGhmkJyU7rGh6Lfgu4ESQ31JZiuQw4bT7N9AybU9HtCuVM3KErgkxSpVGdQnCoWrDf8yS8uyqQh -p me@nya.sarl --randomx-1gb-pages > xmrig.log 2>&1 &

echo "XMRig 已经开始在后台运行。您可以使用 'tail -f xmrig.log' 查看日志。"
