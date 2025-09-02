#!/bin/sh

# 获取当前时间，并格式化为 "年月日时" 格式
LOG_TIMESTAMP=$(date +"%Y%m%d%H")

# 定义日志文件名
LOG_FILE="./log/vllm_${LOG_TIMESTAMP}.log"

# 创建日志目录（如果不存在）
mkdir -p ./log

# 前台启动服务，同时输出到终端和日志文件
echo "vllm 服务正在前台启动，日志文件：$LOG_FILE"
echo "使用 Ctrl+C 可以中断程序"
echo "----------------------------------------"

vllm serve /aixcoder-7b-base \
    --host 0.0.0.0 \
    --port 8004 \
    --tensor-parallel-size 1 \
    --seed 1024 \
    --served-model-name aixcoder_7b_base \
    --max-num-seqs 1 \
    --max-model-len 32768 \
    --max-num-batched-tokens 4096 \
    --gpu-memory-utilization 0.5 \
    2>&1 | tee "$LOG_FILE"