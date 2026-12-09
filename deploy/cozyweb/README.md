# CozyWeb 工具站部署

工具站由 Caddy 提供静态页面。导出脚本从 Omni Tools 0.7.0 的固定镜像摘要提取发行文件。

需要 Docker。运行以下命令，确认输出目录包含 `index.html`。

```sh
cd deploy/cozyweb
./export-static.sh ./site
test -f ./site/index.html
```

将导出目录挂载到 Caddy 容器内的 `/srv/tools/omni`，再把 [站点示例](Caddyfile.example)合并到主 Caddyfile。示例为应用路由回退到 `index.html`。
