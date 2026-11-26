# Xray 分流详细配置步骤

## 第一步：创建 Xray 分流节点

1. 进入 **节点列表**
2. 点击添加
3. 类型选择 **Xray**
4. 协议选择 **分流**
5. 备注填写：`Xray分流`
6. 保存

## 第二步：配置分流规则（按优先级从高到低）

推荐规则顺序：

1. **广告** → `geosite:category-ads-all` → 黑洞
2. **内网** → `geoip:private` → 直连
3. **国内** → `geosite:cn` + `geoip:cn` → 直连
4. **美国服务**（Claude / OpenAI 等）→ 对应美国节点
5. **英国服务**（按需）→ 对应英国节点
6. **默认** → 主力稳定节点

### 常用域名示例

美国相关：
```
domain:anthropic.com
domain:claude.ai
domain:openai.com
domain:chatgpt.com
geosite:openai
```

## 第三步：启用分流节点

在 **基本设置** 中把节点切换为刚才创建的「Xray分流」，开启客户端代理，保存并应用。

## 验证

- 国内网站：显示家庭宽带 IP
- Claude / ChatGPT：显示美国节点 IP
- 其他网站：走默认节点
