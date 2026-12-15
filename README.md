# CozyWeb Tools

CozyWeb 的工具站，使用 Omni Tools 在浏览器里完成图片裁剪、文本整理、格式转换等日常操作。

[访问站点](https://tools.cozyweb.cloud/) · [部署说明](deploy/cozyweb/README.md)

![Omni Tools 界面](docs-images/img.png)

## 功能

所有工具都在浏览器本地处理文件，数据不会上传到服务器。常用类别包括：

- 图片 / 视频 / 音频：缩放、格式转换、裁剪、视频裁剪与倒放
- PDF：拆分、合并与编辑
- 文本 / 列表：大小写转换、列表洗牌、文本格式化
- 日期与时间：日期计算、时区转换
- 数学：质数生成、电压 / 电流 / 电阻计算
- 数据：JSON、CSV 与 XML 工具

完整工具清单和开发说明见[上游 README](README.upstream.md)。

## 快速开始

访问工具站并选择要用的工具。若要在本机试用，准备 Docker 后运行与站点同版本的上游镜像。

```bash
docker run --rm -p 127.0.0.1:8080:80 iib0011/omni-tools:0.7.0
```

打开 `http://127.0.0.1:8080` 即可使用。

## 部署与维护

站点是纯静态文件。使用 Docker 从固定镜像摘要将发行文件导出到空目录，再挂载到 Caddy 容器：

```sh
cd deploy/cozyweb
./export-static.sh ./site
test -f ./site/index.html
```

更新时先导出到新的目录并确认其中有 `index.html`，再切换 Caddy 的挂载。Caddy 示例会把应用路由回退到该入口。[静态导出与反代配置](deploy/cozyweb/README.md)

## 项目结构

| 路径 | 用途 |
| --- | --- |
| `deploy/cozyweb/` | 静态导出脚本、Caddy 示例与部署说明 |
| `src/`、`public/` | Omni Tools v0.7.0 上游前端源码与静态资源 |
| `docs-images/` | 上游界面图片 |

## 上游与许可

工具集基于 [Omni Tools v0.7.0](https://github.com/iib0011/omni-tools/releases/tag/v0.7.0)，由 Ibrahima Gaye Coulibaly 和上游贡献者开发。工具清单、源码开发和测试命令见上游说明。[上游 README](README.upstream.md) · 本项目沿用 MIT 许可证，见 [LICENSE](LICENSE)。
