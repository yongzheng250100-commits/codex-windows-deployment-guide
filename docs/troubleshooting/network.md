# 网络故障

## 诊断步骤

1. **测试基础连通性**
   ```powershell
   Test-NetConnection github.com -Port 443
   Test-NetConnection api.openai.com -Port 443
   ```

2. **检查 DNS 解析**
   ```powershell
   Resolve-DnsName github.com
   ```

3. **检查代理设置**
   ```powershell
   codex config get http_proxy
   codex config get https_proxy
   ```

4. **检查防火墙**
   ```powershell
   # 查看防火墙规则
   Get-NetFirewallRule | Where-Object { $_.DisplayName -like "*Codex*" }
   ```

## 企业网络常见问题

| 问题 | 解决方案 |
| --- | --- |
| 需要代理 | 配置 `http_proxy` 和 `https_proxy` |
| SSL 证书检查 | 添加 `--insecure` 或配置 CA 证书 |
| DNS 过滤 | 使用 8.8.8.8 或企业 DNS |
| 端口限制 | 确保 443 端口开放 |
