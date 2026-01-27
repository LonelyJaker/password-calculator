# 🔐 密码计算器

一个基于 Web 的动态密码计算工具，用于计算8155、8255系列的动态密码和工程模式密码。

[![GitHub Pages](https://img.shields.io/badge/demo-online-brightgreen)](https://your-username.github.io/password-calculator)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

## ✨ 功能特性

- 🔑 **8155&8255加密区动态密码** - 适用于1118dev/release及以后版本
- 🔑 **8255新版动态密码** - 适用于1028至1117dev/release版本
- 🔑 **8255旧版动态密码** - 适用于1028以前版本
- 🏭 **工程模式动态密码** - 蓝牙电话进入使用
- 📅 **可视化日历选择器** - 直观的SOP时间选择
- ⚡ **预设日期快捷按钮** - 快速选择常用日期
- 🔄 **自动更新机制** - 每小时自动重新计算密码
- 📱 **响应式设计** - 完美适配PC端和移动端

## 🚀 快速开始

### 在线使用

直接访问：[https://your-username.github.io/password-calculator](https://your-username.github.io/password-calculator)

### 本地使用

1. **克隆仓库**
   ```bash
   git clone https://github.com/your-username/password-calculator.git
   cd password-calculator
   ```

2. **打开文件**
   - 直接在浏览器中打开 `index.html` 文件即可使用
   - 或使用本地服务器：
     ```bash
     # Python 3
     python -m http.server 8000
     
     # Node.js (需安装 http-server)
     npx http-server
     ```

3. **访问**
   - 浏览器访问：`http://localhost:8000`

## 📖 使用说明

### 计算规则

1. **8155&8255加密区动态密码**
   ```
   密码 = (SOP时间 × 当前时间MMDDHH) 的最后六位
   适用版本：1118dev/release及以后
   ```

2. **8255新版动态密码**
   ```
   密码 = (SOP时间 × 当前时间MMDDHH - 当前小时) 的最后六位
   适用版本：1028至1117dev/release
   ```

3. **8255旧版动态密码**
   ```
   密码 = (旧版SOP时间 × 当前时间MMDDHH - 当前小时) 的最后六位
   适用版本：1028以前
   ```

4. **工程模式动态密码**
   ```
   密码 = (SOP时间 × 当前时间 - 当前小时) 的最后六位
   用途：蓝牙电话进入使用
   ```

### 操作步骤

1. **设置SOP时间**
   - 在"8155&新版8255密码SOP时间"输入框中输入或选择日期
   - 格式：YYYYMMDD（例如：20250930）
   - 可点击日历图标📅使用可视化选择器

2. **设置8255旧版SOP时间**（可选）
   - 可选择预设值：20250530 或 20250830
   - 或使用日历选择器自定义日期

3. **计算密码**
   - 点击"🔢 计算密码"按钮
   - 或在输入框中按回车键

4. **查看结果**
   - 所有密码会实时显示在下方的卡片中
   - 每小时会自动重新计算一次

## 🛠️ 技术栈

- 纯 HTML5 + CSS3 + JavaScript
- 无需任何外部依赖
- 响应式网格布局
- 原生 JavaScript 日期处理

## 📂 项目结构

```
password-calculator/
├── index.html                  # 主页面（当前最新版本）
├── README.md                   # 项目说明文档
├── CHANGELOG.md                # 更新日志
├── LICENSE                     # 开源许可证
├── .gitignore                  # Git忽略规则
├── .github/
│   └── workflows/
│       └── Deploy.yml          # GitHub Actions 自动部署配置
└── history版本/                # 历史版本文件夹
    ├── README.md               # 历史版本说明
    └── *.html                  # 各个历史版本文件
```

## 🔧 自定义配置

### 修改默认SOP时间

编辑 `index.html`，找到以下代码：

```javascript
const dateStates = {
    sopDate: {
        selectedDate: new Date(2025, 8, 30), // 修改这里的日期
        currentDisplayMonth: new Date(2025, 8, 30)
    },
    chip8255OldSopDate: {
        selectedDate: new Date(2025, 4, 30), // 修改这里的日期
        currentDisplayMonth: new Date(2025, 4, 30)
    }
};
```

### 修改预设日期按钮

在 HTML 中找到预设按钮部分：

```html
<div class="preset-dates">
    <button class="preset-date-btn" data-date="20250530" data-target="chip8255OldSopDate">20250530</button>
    <button class="preset-date-btn" data-date="20250830" data-target="chip8255OldSopDate">20250830</button>
    <!-- 添加更多预设日期 -->
</div>
```

## 🚢 部署到 GitHub Pages

1. **Fork 或克隆本仓库**

2. **启用 GitHub Pages**
   - 进入仓库的 Settings → Pages
   - Source 选择 `gh-pages` 分支
   - 保存后等待自动部署

3. **访问您的网站**
   - URL: `https://your-username.github.io/password-calculator`

## 📝 更新日志

查看 [CHANGELOG.md](CHANGELOG.md) 了解详细的版本历史。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 👨‍💻 作者

- **LonelyJaker** - [GitHub](https://github.com/LonelyJaker)

## 🙏 致谢

感谢所有为这个项目做出贡献的人！

## 📞 联系方式

如有问题或建议，请：
- 提交 [Issue](https://github.com/your-username/password-calculator/issues)
- 发送邮件至：your-email@example.com

---

⭐ 如果这个项目对您有帮助，请给它一个 Star！
