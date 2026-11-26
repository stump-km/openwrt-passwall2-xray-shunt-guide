# DoH vs DoT 对比

| 维度 | DoH (DNS over HTTPS) | DoT (DNS over TLS) |
|------|----------------------|--------------------|
| 端口 | 443 | 853 |
| 隐蔽性 | 高（混在 HTTPS 中） | 较低 |
| 抗封锁 | 较强 | 较弱 |
| 性能 | 稍高开销 | 更轻量 |
| 中国大陆 | 更推荐 | 境外易被干扰 |

**建议**：在 PassWall2 中，远程 DNS 优先使用 **DoH**。

常用地址：

- 阿里 DoH：`https://dns.alidns.com/dns-query`
- 腾讯 DoH：`https://doh.pub/dns-query`
- Google DoH：`https://dns.google/dns-query`
- Cloudflare DoH：`https://cloudflare-dns.com/dns-query`
