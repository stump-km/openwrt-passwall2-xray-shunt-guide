# PassWall2 安装与基础配置

## 安装方式

### 方法一：使用 ImmortalWrt 自带源（推荐）

```bash
opkg update
opkg install luci-app-passwall2
```

如缺少依赖，可添加 PassWall 官方源后安装。

### 方法二：手动安装 ipk

从 [openwrt-passwall2 Releases](https://github.com/Openwrt-Passwall/openwrt-passwall2/releases) 下载对应架构的包进行安装。

## 基础配置流程

1. 进入 **服务 → PassWall2**
2. 添加机场订阅（订阅链接）
3. 更新节点列表
4. 选择一个稳定节点进行测试
5. 开启「主开关」和「客户端代理」
6. 保存并应用，测试百度 / Google / GitHub 连通性

确认基础代理可用后，再进行 Xray 分流配置。
