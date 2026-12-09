# 如果你已有 APK 文件的快速配置

如果你已经有构建好的 Android APK 文件，不需要在 GitHub Actions 中构建，可以使用这个简化的配置。

## 方式 1: APK 在仓库中

如果 APK 文件较小（< 100MB），可以直接放在仓库中：

```yaml
name: Quick Android Test

on:
  workflow_dispatch:

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      
      - name: Install mobile-agent-testers
        run: npm install -g mobile-agent-testers
      
      - name: Run AI Tests
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          mobile-agent-testers \
            --platform android \
            --apk ./apk/app-debug.apk \
            --android-personas "device=Pixel_6,language=zh-CN"
      
      - name: Upload Reports
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-reports
          path: reports/
```

**使用步骤**：
1. 将 APK 放在 `apk/` 目录
2. 修改 workflow 中的路径
3. 推送到 GitHub

## 方式 2: 从 URL 下载 APK

如果 APK 托管在其他地方（如 Release、云存储）：

```yaml
name: Test with External APK

on:
  workflow_dispatch:
    inputs:
      apk_url:
        description: 'APK 下载地址'
        required: true
        default: 'https://github.com/your-org/your-app/releases/latest/download/app.apk'

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Download APK
        run: |
          wget "${{ github.event.inputs.apk_url }}" -O app.apk
          ls -lh app.apk
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      
      - name: Install and Run Tests
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          npm install -g mobile-agent-testers
          mobile-agent-testers --platform android --apk app.apk
      
      - name: Upload Reports
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-reports
          path: reports/
```

**使用步骤**：
1. 手动触发 workflow
2. 输入 APK 下载 URL
3. 等待测试完成

## 方式 3: 从另一个 Workflow 获取 APK

如果你有单独的构建 workflow：

```yaml
name: Test Built APK

on:
  workflow_run:
    workflows: ["Build Android"]
    types:
      - completed

jobs:
  test:
    runs-on: ubuntu-latest
    if: ${{ github.event.workflow_run.conclusion == 'success' }}
    
    steps:
      - uses: actions/checkout@v4
      
      - name: Download APK from Previous Workflow
        uses: actions/download-artifact@v4
        with:
          name: app-debug
          run-id: ${{ github.event.workflow_run.id }}
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      
      - name: Install and Run Tests
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          npm install -g mobile-agent-testers
          mobile-agent-testers --platform android --apk app-debug.apk
      
      - name: Upload Reports
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-reports
          path: reports/
```

## 方式 4: 本地构建，GitHub 测试

在本地构建 APK，然后推送到 GitHub 进行测试：

**步骤**：

1. 本地构建 APK：
```bash
./gradlew assembleDebug
```

2. 创建 `apk/` 目录并复制 APK：
```bash
mkdir -p apk
cp app/build/outputs/apk/debug/app-debug.apk apk/
```

3. 添加到 Git（注意 .gitignore）：
```bash
git add apk/app-debug.apk
git commit -m "Add debug APK for testing"
git push
```

4. 触发 workflow（使用方式 1 的配置）

## 推荐方式

| 场景 | 推荐方式 | 优点 |
|------|---------|------|
| 快速测试现有 APK | 方式 1 | 最简单 |
| APK > 100MB | 方式 2 | 不占用仓库空间 |
| 已有构建流程 | 方式 3 | 自动化程度高 |
| 本地开发测试 | 方式 4 | 完全控制 |

## 注意事项

⚠️ **APK 大小限制**：
- GitHub 单文件限制：100 MB
- 仓库总大小建议：< 1 GB
- 如果 APK > 100MB，使用方式 2 或 3

⚠️ **安全性**：
- 不要上传包含真实 API Keys 的 APK
- Release APK 应使用方式 2 或 3
- Debug APK 可以使用方式 1 或 4
