# DNS 防污染配置

## 推荐方案：Dnsmasq + ChinaDNS-NG

### 配置要点

- **DNS 分流模式**：Dnsmasq + ChinaDNS-NG
- **直连 DNS**（国内）：
  - 223.5.5.5（阿里）
  - 119.29.29.29（腾讯）
- **远程 DNS**（国外，走代理）：
  - 优先使用 DoH：`https://dns.google/dns-query` 或 `https://cloudflare-dns.com/dns-query`
  - 或 DoT：`tls://8.8.8.8`
- 开启路由器本机代理与客户端代理

### 为什么需要分离直连与远程 DNS？

- 国内域名用国内 DNS → 速度快、无污染
- 国外域名通过代理查询 → 避免被抢答假 IP

## 验证方法

访问 https://browserleaks.com/dns 检查解析结果是否符合预期。
