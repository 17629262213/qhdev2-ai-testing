# 📝 填写指南 - 测试登录后的完整功能

## 🎯 需要填写 3 个地方

---

## 1️⃣ 代理密钥

**文件**：`run-local-test-with-login.ps1`

**位置**：第 10 行

**原内容**：
```powershell
$env:ANTHROPIC_API_KEY = "填写你的代理密钥"
```

**修改为**：
```powershell
$env:ANTHROPIC_API_KEY = "你的实际代理密钥"
```

**示例**：
```powershell
$env:ANTHROPIC_API_KEY = "sk-ant-xxxxxxxxxxxxx"
```

---

## 2️⃣ 测试账号用户名

**文件**：`run-local-test-with-login.ps1`

**位置**：第 13 行

**原内容**：
```powershell
$LOGIN_USERNAME = "填写测试账号"
```

**修改为**：
```powershell
$LOGIN_USERNAME = "你的测试账号用户名"
```

**示例**：
```powershell
$LOGIN_USERNAME = "test_user"
```

---

## 3️⃣ 测试账号密码

**文件**：`run-local-test-with-login.ps1`

**位置**：第 14 行

**原内容**：
```powershell
$LOGIN_PASSWORD = "填写测试密码"
```

**修改为**：
```powershell
$LOGIN_PASSWORD = "你的测试账号密码"
```

**示例**：
```powershell
$LOGIN_PASSWORD = "Test@123456"
```

---

## ✅ 完整示例

修改后的配置部分应该像这样：

```powershell
# 1. 代理配置
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:12654/claude-proxy"
$env:ANTHROPIC_API_KEY = "sk-ant-xxxxxxxxxxxxx"  # ← 你的实际密钥

# 2. 网站登录信息
$LOGIN_USERNAME = "test_user"      # ← 你的测试账号
$LOGIN_PASSWORD = "Test@123456"    # ← 你的测试密码

# 3. 网站地址（无需修改）
$WEBSITE_URL = "https://qhdev2.pinpianyi.cn/"
$LOGIN_URL = "https://qhdev2.pinpianyi.cn/index.php/Retail/Login/index.html"
```

---

## 🔧 如何编辑文件

### 方法 1：使用记事本

```powershell
# 在 PowerShell 中运行
notepad D:\mobile-agent-testers-example\run-local-test-with-login.ps1
```

### 方法 2：使用 VS Code

```powershell
# 在 PowerShell 中运行
code D:\mobile-agent-testers-example\run-local-test-with-login.ps1
```

### 方法 3：Windows 资源管理器

1. 打开文件夹：`D:\mobile-agent-testers-example`
2. 右键点击 `run-local-test-with-login.ps1`
3. 选择 "编辑" 或 "用记事本打开"

---

## 🚀 填写完成后如何运行

在 PowerShell 中运行：

```powershell
cd D:\mobile-agent-testers-example
.\run-local-test-with-login.ps1
```

---

## ⚠️ 安全提示

### 1. 使用测试账号

- ✅ 创建专门的测试账号
- ✅ 使用低权限的账号
- ❌ 不要使用管理员账号
- ❌ 不要使用包含重要数据的真实账号

### 2. 本地安全

- ✅ 密码保存在本地文件中
- ✅ 已在 `.gitignore` 中排除，不会上传到 GitHub
- ⚠️ 其他人如果能访问你的电脑，可能会看到这个文件
- 💡 测试完成后，可以删除文件中的密码

### 3. 如果网站有验证码

如果登录页面有验证码或其他验证机制：
- AI 可能无法自动登录
- 建议联系网站管理员暂时关闭验证码（仅测试账号）
- 或使用方案 A：只测试登录页面本身

---

## 🔍 检查配置是否正确

填写完成后，脚本会自动检查：

1. ✅ 代理服务是否运行
2. ✅ 是否填写了密钥
3. ✅ 是否填写了账号密码

如果有遗漏，会提示你补充。

---

## 📊 AI 会测试什么

登录成功后，AI 会测试：

### 功能测试
- ✅ 主要功能页面的加载
- ✅ 导航菜单和页面跳转
- ✅ 表单提交和数据处理
- ✅ 按钮和交互功能

### 兼容性测试
- ✅ 移动端响应式布局（iPhone, Android）
- ✅ 平板布局（iPad）
- ✅ 深色模式兼容性
- ✅ 不同字体大小

### 问题检测
- 🐛 页面崩溃和错误
- 🐛 功能异常和断开的流程
- 🐛 UI 显示问题
- 🐛 交互问题

---

## ⏱️ 预计时间

- 准备和登录：2-3 分钟
- 功能测试：15-20 分钟
- **总计**：约 20 分钟

---

## 📦 测试报告

测试完成后，会生成：

```
D:\mobile-agent-testers-example\
├── reports\          # 详细的文字报告
├── screenshots\      # 带编号的操作截图
└── logs\             # 测试日志
```

脚本会自动打开报告目录！

---

## 💬 有问题？

- 如果不确定代理密钥格式，先试试运行，看错误提示
- 如果登录失败，检查账号密码是否正确
- 如果有验证码问题，告诉我，我可以提供其他方案

填写完成后，直接运行测试即可！🚀
