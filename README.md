# OpenWrt + PassWall2 + Xray 分流一键部署方案

全屋透明代理 + 地区智能分流（国内直连 / 美国节点 / 英国节点）解决方案。

支持**一键安装脚本**，尽量减少手动配置。

## 一键部署（推荐）

### 前提条件

- 已刷好 **ImmortalWrt** 或 OpenWrt（推荐 x86_64 / N100 软路由）
- 路由器能正常上网
- 已通过 SSH 登录路由器

### 一键安装命令

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/stump-km/openwrt-passwall2-xray-shunt-guide/main/scripts/install.sh)"
```

脚本会自动完成：

1. 添加 PassWall 软件源
2. 安装 PassWall2 + 必要依赖 + Xray
3. 安装 ChinaDNS-NG 相关支持
4. 基础服务优化
5. 提示后续手动步骤（添加订阅 + 配置分流）

> 注意：机场订阅和具体分流规则因人而异，脚本安装完后仍需手动添加订阅并创建 Xray 分流节点。

### 一键配置辅助脚本（安装后使用）

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/stump-km/openwrt-passwall2-xray-shunt-guide/main/scripts/setup-dns.sh)"
```

用于快速设置推荐的 DNS 防污染参数。

## 项目目标

- 路由器级透明代理（客户端无感知）
- Xray 精细化地区分流
- 有效防护 DNS 污染
- 软路由优先的稳定方案

## 推荐硬件

- **首选**：N100 / N305 迷你主机（旁路由模式）
- 次选：高规格支持 OpenWrt 的硬路由
- **不推荐**：旧手机（稳定性差）

## 文档目录

- [硬件选型与软硬路由对比](docs/01-hardware-comparison.md)
- [PassWall2 安装与基础配置](docs/02-passwall2-install.md)
- [Xray 分流详细配置](docs/03-xray-shunt-config.md)
- [DNS 防污染配置](docs/04-dns-anti-pollution.md)
- [DoH vs DoT 对比](docs/05-doh-vs-dot.md)
- [常见问题与排错](docs/06-troubleshooting.md)
- [一键脚本说明](scripts/README.md)

## 手动完整流程（如果不用脚本）

见 `docs/` 目录下的详细文档。

## 相关上游项目

- [ImmortalWrt](https://github.com/immortalwrt/immortalwrt)
- [PassWall2](https://github.com/Openwrt-Passwall/openwrt-passwall2)
- [openwrt-passwall-packages](https://github.com/Openwrt-Passwall/openwrt-passwall-packages)
- [Xray-core](https://github.com/XTLS/Xray-core)

## 免责声明

本仓库仅供技术学习与个人网络优化参考，请遵守当地法律法规。

## License

MIT
