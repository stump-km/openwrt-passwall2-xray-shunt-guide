#!/bin/sh
# PassWall2 DNS 防污染快速配置脚本
# 使用推荐参数：ChinaDNS-NG + 国内直连 DNS + 远程加密 DNS

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  PassWall2 DNS 防污染快速配置${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

if [ "$(id -u)" -ne 0 ]; then
    echo "请使用 root 用户运行"
    exit 1
fi

# 检查 PassWall2 是否存在
if [ ! -d /etc/config ] || ! opkg list-installed | grep -q passwall; then
    echo -e "${YELLOW}未检测到 PassWall2，请先运行 install.sh${NC}"
    exit 1
fi

echo -e "${GREEN}正在应用推荐 DNS 配置...${NC}"
echo ""
echo "推荐配置如下："
echo "  - 分流模式: Dnsmasq + ChinaDNS-NG"
echo "  - 直连 DNS: 223.5.5.5, 119.29.29.29"
echo "  - 远程 DNS: 优先 DoH (dns.google / cloudflare)"
echo ""

echo -e "${YELLOW}注意：PassWall2 的 DNS 参数主要通过 LuCI 界面配置。${NC}"
echo -e "${YELLOW}脚本将输出建议配置，并尝试做基础优化。${NC}"
echo ""

# 基础网络优化（示例）
uci set dhcp.@dnsmasq[0].cachesize='10000' 2>/dev/null || true
uci set dhcp.@dnsmasq[0].min_cache_ttl='30' 2>/dev/null || true
uci commit dhcp 2>/dev/null || true

echo -e "${GREEN}已优化 dnsmasq 缓存参数${NC}"
echo ""
echo -e "${GREEN}请按以下步骤在 LuCI 中完成最终配置：${NC}"
echo ""
echo "1. 进入 服务 → PassWall2 → DNS 设置"
echo "2. DNS 分流模式选择：Dnsmasq + ChinaDNS-NG"
echo "3. 直连 DNS 填写：223.5.5.5 或 119.29.29.29"
echo "4. 远程 DNS 选择 DoH，地址示例："
echo "     https://dns.google/dns-query"
echo "     或 https://cloudflare-dns.com/dns-query"
echo "5. 过滤模式选择通过代理请求远程 DNS"
echo "6. 保存并应用，然后重启 PassWall2 服务"
echo ""
echo -e "验证命令：浏览器打开 https://browserleaks.com/dns"
echo ""
