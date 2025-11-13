#!/bin/bash
# 快速检测 XGVMI 支持（简洁版）

echo "MLX5 XGVMI 检测结果："
echo "━━━━━━━━━━━━━━━━━━━━━━━━"

UCX_LOG_LEVEL=debug ./install/bin/ucx_info -d 2>&1 | \
    awk '/mlx5_[0-9]+: XGVMI is supported/ {
        match($0, /mlx5_[0-9]+/)
        dev = substr($0, RSTART, RLENGTH)
        print dev " ✓ 支持"
    }
    /mlx5_[0-9]+: XGVMI is not supported/ {
        match($0, /mlx5_[0-9]+/)
        dev = substr($0, RSTART, RLENGTH)
        print dev " ✗ 不支持"
    }' | sort -u

echo "━━━━━━━━━━━━━━━━━━━━━━━━"
