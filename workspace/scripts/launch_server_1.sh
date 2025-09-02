#!/bin/sh

# 获取当前时间，并格式化为 "年月日时" 格式
LOG_TIMESTAMP=$(date +"%Y%m%d%H")

# 定义日志文件名
LOG_FILE="./log/log1/vllm_${LOG_TIMESTAMP}.log"

# 后台启动服务，日志输出到日志文件
nohup vllm serve /aixcoder-7b-base \
    --host 0.0.0.0 \
    --port 8001 \
    --tensor-parallel-size 1 \
    --seed 1024 \
    --served-model-name aixcoder_7b_base \
    --max-num-seqs 1 \
    --max-model-len 32768 \
    --max-num-batched-tokens 4096 \
    --gpu-memory-utilization 0.95 \
    > "$LOG_FILE" 2>&1 &
    
# 输出提示信息
echo "vllm 服务已在后台启动，日志文件：$LOG_FILE"
exec tail -F "$LOG_FILE"