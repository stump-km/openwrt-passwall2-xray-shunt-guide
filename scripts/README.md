# 一键部署脚本说明

## 脚本列表

| 脚本 | 功能 |
|------|------|
| `install.sh` | 一键安装 PassWall2、Xray、基础依赖 |
| `setup-dns.sh` | DNS 防污染推荐配置辅助 |

## 使用方法

### 1. 安装核心组件

SSH 登录路由器后执行：

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/stump-km/openwrt-passwall2-xray-shunt-guide/main/scripts/install.sh)"
```

### 2. 配置 DNS（可选）

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/stump-km/openwrt-passwall2-xray-shunt-guide/main/scripts/setup-dns.sh)"
```

## 注意事项

1. **必须先刷好 OpenWrt / ImmortalWrt**，脚本不会帮你刷机。
2. 机场订阅链接、具体节点、分流规则需要你自己配置（涉及个人账号）。
3. 不同 OpenWrt 版本的软件源可能不同，如果 `opkg install` 失败，请手动从 GitHub Releases 下载对应 ipk。
4. 建议在旁路由模式下使用，降低风险。
5. 安装完成后务必测试连通性，再启用全屋客户端代理。

## 后续手动步骤（无法完全自动化的部分）

1. 添加机场订阅
2. 创建 Xray 分流节点
3. 配置分流规则（国内直连、美国节点、英国节点等）
4. 在基本设置中启用分流节点 + 客户端代理
5. 根据实际情况微调 DNS

详细步骤请参考仓库 `docs/` 目录。
