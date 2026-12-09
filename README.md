# Mobile Agent Testers 示例配置

这个仓库展示了如何使用 [mobile-agent-testers](https://github.com/pierridotite/mobile-agent-testers) 在 GitHub Actions 上运行 AI 自动化测试。

## 📋 前置准备

### 1. 获取 Anthropic API Key

1. 访问 [console.anthropic.com](https://console.anthropic.com)（需要代理）
2. 注册/登录账号
3. 创建新的 API Key
4. 充值账户（建议至少 $10）

### 2. 配置 GitHub Secrets

1. 进入你的 GitHub 仓库
2. 点击 **Settings** → **Secrets and variables** → **Actions**
3. 点击 **New repository secret**
4. 添加以下 Secret：
   - **Name**: `ANTHROPIC_API_KEY`
   - **Value**: 你的 API Key（格式：`sk-ant-xxxxx`）

## 🚀 使用方法

### Android 应用测试

使用 `.github/workflows/android-ai-test.yml`

**前置条件**：
- 有 Android 项目和 `gradlew` 构建脚本
- 或者有现成的 APK 文件

**触发方式**：
```bash
# 方式 1：手动触发
# 进入 GitHub Actions 页面，点击 "Run workflow"

# 方式 2：推送代码
git push origin main
```

**测试场景**：
- Pixel 6 (中文, 普通字体, 浅色模式)
- Pixel 7 (英文, 大字体, 深色模式)
- Samsung Galaxy S21 (中文, 小字体, 深色模式)

### Web 应用测试

使用 `.github/workflows/web-ai-test.yml`

**前置条件**：
- 有 Node.js Web 项目
- 有 `npm run build` 和 `npm run start` 脚本

**测试场景**：
- iPhone 14 (中文, 浅色模式)
- Pixel 6 (英文, 深色模式)
- iPad Pro (中文, 浅色模式)

## 📊 查看测试报告

测试完成后：

1. 进入 GitHub Actions 页面
2. 点击完成的 workflow run
3. 在页面底部 **Artifacts** 部分下载报告
4. 解压查看：
   - `reports/` - Bug 报告文本
   - `screenshots/` - 带编号的操作截图

## 💰 成本估算

根据测试场景数量：
- **3 个场景**：约 $1-2
- **5 个场景**：约 $2-3
- **10 个场景**：约 $3-5
- **20 个场景**：约 $5-8

## 🔧 自定义配置

### 修改测试场景

编辑 workflow 文件中的 `--android-personas` 或 `--web-personas` 参数：

```yaml
--android-personas "
  device=Pixel_6,language=zh-CN,text_size=normal,dark_mode=false;
  device=Samsung_Galaxy_S21,language=en-US,text_size=large,dark_mode=true;
  device=OnePlus_9,language=ja-JP,text_size=normal,dark_mode=true
"
```

### 可用配置选项

| 参数 | 选项 | 说明 |
|------|------|------|
| `device` | Pixel_6, Samsung_Galaxy_S21, OnePlus_9, 等 | 设备型号 |
| `language` | zh-CN, en-US, ja-JP, es-ES, 等 | 系统语言 |
| `text_size` | small, normal, large | 文字大小 |
| `dark_mode` | true, false | 深色模式 |

## 🐛 常见问题

### 1. API Key 无效
**错误**：`Error: Invalid API key`

**解决**：检查 GitHub Secrets 中的 `ANTHROPIC_API_KEY` 是否正确

### 2. APK 未找到
**错误**：`APK file not found`

**解决**：检查 APK 构建路径，常见路径：
- `app/build/outputs/apk/debug/app-debug.apk`
- `app/build/outputs/apk/release/app-release.apk`

### 3. 余额不足
**错误**：`Insufficient credits`

**解决**：登录 console.anthropic.com 充值账户

### 4. 测试超时
**错误**：`Workflow timed out`

**解决**：增加 `timeout-minutes` 或减少测试场景数量

## 📚 更多资源

- [mobile-agent-testers 官方文档](https://github.com/pierridotite/mobile-agent-testers)
- [配置文档](https://github.com/pierridotite/mobile-agent-testers/blob/main/docs/configuration.md)
- [教程：20 AI Testers, 20 Phones, $5](https://dev.to/ovulab/20-ai-testers-20-phones-5-put-your-app-through-a-crowd-test-13dc)

## 📝 许可证

MIT License

---

**生成工具**: 使用 Claude Code 创建
