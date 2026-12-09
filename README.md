# CozyWeb Tools

CozyWeb 的工具站，使用 Omni Tools 在浏览器里完成图片裁剪、文本整理、格式转换等日常操作。

[![上游 Omni Tools v0.7.0](https://img.shields.io/badge/Omni_Tools-v0.7.0-216869)](https://github.com/iib0011/omni-tools/releases/tag/v0.7.0) · [打开工具站](https://tools.cozyweb.cloud/)

## 本地试用

准备 Docker 后，可在本机启动与站点同版本的上游镜像。

```bash
docker run --rm -p 127.0.0.1:8080:80 iib0011/omni-tools:0.7.0
```

打开 `http://127.0.0.1:8080`，选择一个工具即可使用。

## 站点部署

线上站点使用从固定镜像提取的静态文件，由 Caddy 提供服务。部署目录中的脚本用于准备发行文件，Caddy 示例包含工具页面的路由回退规则。[CozyWeb 部署说明](deploy/cozyweb/)

## 上游与许可证

工具集来自 [Omni Tools](https://github.com/iib0011/omni-tools)，由 Ibrahima Gaye Coulibaly 和上游贡献者开发。工具清单、源码开发和测试命令见上游说明。[上游 README](README.upstream.md) · [MIT 许可证](LICENSE)
