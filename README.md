# yusea-nas

A lightweight personal NAS web UI for chengbuwan, running [Alist](https://github.com/AlistGo/alist) on Railway (Free plan) with Cloudflare R2 as the storage backend.

## How it works

- **App**: Alist (file listing, upload/download, preview, WebDAV) in a container.
- **Storage**: Cloudflare R2 bucket `yusea-nas` (10 GB free tier, S3-compatible), mounted in Alist as an S3 storage. Alist's own database/config lives on a 500 MB Railway volume.
- **Hosting**: Railway Free plan service in Singapore; sleeps when idle and wakes on request.
- **Admin password**: set once from the `ALIST_ADMIN_PASSWORD` environment variable on first boot; change it in the Alist UI afterwards.

## Deploy

Railway builds the Dockerfile from this repo. Required setup:

1. Create a Railway service from this repo.
2. Attach a volume mounted at `/opt/alist/data`.
3. Set `ALIST_ADMIN_PASSWORD`.
4. Generate a service domain with target port `5244`.
5. In Alist admin, add an S3 storage pointing at the R2 bucket.

---

# yusea-nas（中文）

给 chengbuwan 的轻量个人 NAS 网页界面：在 Railway（免费档）上运行 [Alist](https://github.com/AlistGo/alist)，存储后端用 Cloudflare R2。

## 结构

- **应用**：Alist（文件列表、上传下载、预览、WebDAV），容器运行。
- **存储**：Cloudflare R2 存储桶 `yusea-nas`（免费额度 10 GB，S3 兼容），在 Alist 里挂为 S3 存储；Alist 自己的数据库和配置放在 500 MB 的 Railway 卷上。
- **托管**：Railway 免费档新加坡服务，闲置休眠、来请求唤醒。
- **管理员密码**：首次启动时由环境变量 `ALIST_ADMIN_PASSWORD` 设置一次，之后在 Alist 界面里改。

## 部署

Railway 从本仓库构建 Dockerfile。需要的设置：

1. 用本仓库创建 Railway 服务。
2. 挂一个卷到 `/opt/alist/data`。
3. 设置 `ALIST_ADMIN_PASSWORD`。
4. 生成服务域名，目标端口 `5244`。
5. 在 Alist 管理后台添加指向 R2 存储桶的 S3 存储。
