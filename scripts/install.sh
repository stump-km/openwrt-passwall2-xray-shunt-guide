#!/bin/sh
# OpenWrt PassWall2 + Xray 一键安装脚本
# 适用于 ImmortalWrt / OpenWrt (x86_64 优先)

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  PassWall2 + Xray 一键安装脚本${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# 检查是否为 root
if [ "$(id -u)" -ne 0 ]; then
    echo -e "${RED}请使用 root 用户运行此脚本${NC}"
    exit 1
fi

# 检查架构
ARCH=$(uname -m)
echo -e "当前架构: ${YELLOW}${ARCH}${NC}"

if [ "$ARCH" != "x86_64" ] && [ "$ARCH" != "aarch64" ]; then
    echo -e "${YELLOW}警告: 非 x86_64/aarch64 架构，部分包可能不兼容${NC}"
fi

echo ""
echo -e "${GREEN}[1/6] 更新软件包列表...${NC}"
opkg update || {
    echo -e "${RED}opkg update 失败，请检查网络${NC}"
    exit 1
}

echo ""
echo -e "${GREEN}[2/6] 添加 PassWall 相关软件源...${NC}"

# 尝试添加常用 PassWall 源（根据实际可用源调整）
if ! grep -q "passwall" /etc/opkg/customfeeds.conf 2>/dev/null; then
    echo "src/gz passwall https://mirrors.cloud.tencent.com/immortalwrt/releases/24.10-SNAPSHOT/packages/x86_64/passwall_packages" >> /etc/opkg/customfeeds.conf 2>/dev/null || true
    echo "src/gz passwall_luci https://mirrors.cloud.tencent.com/immortalwrt/releases/24.10-SNAPSHOT/packages/x86_64/passwall_luci" >> /etc/opkg/customfeeds.conf 2>/dev/null || true
fi

opkg update || true

echo ""
echo -e "${GREEN}[3/6] 安装核心依赖...${NC}"

# 基础依赖
opkg install wget-ssl curl ca-bundle ca-certificates 2>/dev/null || true
opkg install kmod-nft-tproxy kmod-inet-diag 2>/dev/null || true

echo ""
echo -e "${GREEN}[4/6] 安装 PassWall2 和 Xray...${NC}"

# 尝试安装 PassWall2
if opkg list-installed | grep -q "luci-app-passwall2"; then
    echo -e "${YELLOW}PassWall2 已安装，跳过${NC}"
else
    opkg install luci-app-passwall2 || {
        echo -e "${YELLOW}官方源安装失败，尝试其他方式...${NC}"
        # 备用：提示用户手动下载
        echo -e "${YELLOW}请手动从以下地址下载对应架构的 ipk 安装：${NC}"
        echo "https://github.com/Openwrt-Passwall/openwrt-passwall2/releases"
    }
fi

# 安装 Xray
opkg install xray-core 2>/dev/null || opkg install v2ray-core 2>/dev/null || true

echo ""
echo -e "${GREEN}[5/6] 安装 DNS 相关组件...${NC}"
opkg install chinadns-ng 2>/dev/null || true
opkg install dns2socks 2>/dev/null || true

echo ""
echo -e "${GREEN}[6/6] 基础优化...${NC}"

# 开启必要服务
/etc/init.d/passwall2 enable 2>/dev/null || true

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  安装阶段完成！${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}接下来请手动完成以下步骤：${NC}"
echo ""
echo "1. 打开 LuCI 界面 → 服务 → PassWall2"
echo "2. 添加你的机场订阅链接"
echo "3. 更新节点列表"
echo "4. 创建 Xray 分流节点（协议选择「分流」）"
echo "5. 配置分流规则（国内直连 + 美国/英国节点）"
echo "6. 在基本设置中选择该分流节点，开启客户端代理"
echo "7. 配置 DNS（推荐使用仓库提供的 setup-dns.sh）"
echo ""
echo -e "DNS 快速配置命令："
echo -e "${GREEN}sh -c \"\$(curl -fsSL https://raw.githubusercontent.com/stump-km/openwrt-passwall2-xray-shunt-guide/main/scripts/setup-dns.sh)\"${NC}"
echo ""
echo -e "详细教程：https://github.com/stump-km/openwrt-passwall2-xray-shunt-guide"
echo ""
