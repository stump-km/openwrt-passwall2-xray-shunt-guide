# OpenWrt + PassWall2 + Xray 分流完整部署方案

全屋透明代理 + 地区智能分流（国内直连 / 美国节点 / 英国节点）解决方案。

适用于想替代 Shadowrocket 等客户端、追求更高稳定性和全设备覆盖的用户。

## 项目目标

- 实现路由器级别的透明代理（客户端无感知）
- 使用 Xray 分流实现精细化地区路由
- 有效防护 DNS 污染
- 提供软路由 vs 硬路由选型建议
- 给出可落地的完整配置步骤

## 推荐架构

**最优方案：x86 软路由（旁路由模式）**

- 硬件：N100 / N305 等迷你主机（推荐）
- 系统：ImmortalWrt 或官方 OpenWrt
- 插件：PassWall2 + Xray-core
- 部署方式：旁路由（主路由负责拨号，软路由负责代理）

**备选方案：刷机硬路由**

- 适合已有支持 OpenWrt 的路由器（如部分小米、华硕、网件型号）
- 性能和稳定性通常不如 x86 软路由

**不推荐：旧手机**

- 稳定性差、发热、后台杀进程、续航与供电问题明显，不适合长期作为网关使用。

## 核心组件

| 组件 | 推荐项目 | 说明 |
|------|----------|------|
| 固件 | [ImmortalWrt](https://github.com/immortalwrt/immortalwrt) | 对国内用户友好，插件丰富 |
| 代理插件 | [PassWall2](https://github.com/Openwrt-Passwall/openwrt-passwall2) | 本方案主力 |
| 依赖包 | [openwrt-passwall-packages](https://github.com/Openwrt-Passwall/openwrt-passwall-packages) | 配套依赖 |
| 核心 | [Xray-core](https://github.com/XTLS/Xray-core) | 分流能力强 |

## 文档目录

- [硬件选型与软硬路由对比](docs/01-hardware-comparison.md)
- [PassWall2 安装与基础配置](docs/02-passwall2-install.md)
- [Xray 分流详细配置](docs/03-xray-shunt-config.md)
- [DNS 防污染配置（ChinaDNS-NG + DoH/DoT）](docs/04-dns-anti-pollution.md)
- [DoH vs DoT 对比](docs/05-doh-vs-dot.md)
- [常见问题与排错](docs/06-troubleshooting.md)

## 快速开始

1. 准备硬件（推荐 N100 软路由）
2. 刷入 ImmortalWrt
3. 安装 PassWall2 及相关依赖
4. 添加机场订阅
5. 创建 Xray 分流节点并配置规则
6. 配置 DNS 防污染
7. 开启客户端代理，全屋生效

详细步骤见 `docs/` 目录。

## 免责声明

本仓库仅提供技术学习与个人网络优化参考。请遵守当地法律法规，合理使用代理工具。

## License

MIT
