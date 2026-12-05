# 隐私政策 / 支持页托管说明

App Store Connect 需要可公网访问的 **HTTPS** 链接。仓库里已准备好：

- [`privacy.html`](./privacy.html) — 隐私政策
- [`support.html`](./support.html) — 支持与帮助

## 发布前必改

打开 `support.html`，把占位邮箱：

```text
REPLACE_WITH_YOUR_EMAIL@example.com
```

换成你的真实联系邮箱（两处：`mailto:` 与显示文字）。

## 推荐：GitHub Pages

1. 将本项目推到 GitHub 仓库（公开或私有均可；Pages 对私有仓可能需付费计划）
2. 仓库 **Settings → Pages**
3. Source 选 **Deploy from a branch**
4. Branch 选 `main`（或你的默认分支），Folder 选 `/docs`
5. 保存后等待一两分钟

得到类似地址：

```text
https://<你的用户名>.github.io/<仓库名>/privacy.html
https://<你的用户名>.github.io/<仓库名>/support.html
```

把这两个 URL 填进 App Store Connect 的「隐私政策」和「技术支持网址」。

## 其他方式

任意静态托管均可，例如：

- Cloudflare Pages / Netlify / Vercel：直接上传 `docs` 目录
- 你已有的个人网站：把两个 HTML 放到任意可访问路径

确保用手机浏览器能打开，且为 `https://`。
