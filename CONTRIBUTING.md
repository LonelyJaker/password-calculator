# 贡献指南

感谢您考虑为密码计算器项目做出贡献！

## 🌟 贡献方式

您可以通过以下方式为项目做出贡献：

- 🐛 报告 Bug
- 💡 提出新功能建议
- 📝 改进文档
- 💻 提交代码

## 📋 行为准则

请遵守以下基本准则：

1. 尊重所有贡献者
2. 使用友好和包容的语言
3. 接受建设性的批评
4. 关注对社区最有利的事情

## 🐛 报告 Bug

在报告 Bug 之前，请：

1. 检查 [Issues](https://github.com/your-username/password-calculator/issues) 确认问题尚未被报告
2. 确定问题可以稳定复现

提交 Bug 报告时，请包含：

- 问题的清晰描述
- 复现步骤
- 预期行为
- 实际行为
- 浏览器和操作系统信息
- 截图（如果适用）

### Bug 报告模板

```markdown
**问题描述**
简要描述问题

**复现步骤**
1. 打开页面
2. 点击 '...'
3. 输入 '...'
4. 看到错误

**预期行为**
应该显示什么

**实际行为**
实际显示了什么

**环境信息**
- 浏览器: [例如 Chrome 120]
- 操作系统: [例如 Windows 11]
- 设备: [例如 Desktop]

**截图**
如果适用，添加截图帮助说明问题
```

## 💡 功能建议

提交功能建议时，请：

1. 清楚地描述建议的功能
2. 解释为什么这个功能有用
3. 如果可能，提供示例或参考

### 功能建议模板

```markdown
**功能描述**
清楚简洁地描述您想要的功能

**解决的问题**
这个功能解决了什么问题？

**建议的实现方式**
您认为应该如何实现？

**替代方案**
您考虑过的其他解决方案

**附加信息**
其他相关信息或截图
```

## 💻 代码贡献

### 开发流程

1. **Fork 项目**
   ```bash
   # 点击 GitHub 页面的 Fork 按钮
   ```

2. **克隆您的 Fork**
   ```bash
   git clone https://github.com/YOUR-USERNAME/password-calculator.git
   cd password-calculator
   ```

3. **创建功能分支**
   ```bash
   git checkout -b feature/your-feature-name
   # 或
   git checkout -b fix/your-bug-fix
   ```

4. **进行更改**
   - 遵循现有代码风格
   - 添加必要的注释
   - 确保代码可读性

5. **测试您的更改**
   - 在多个浏览器中测试（Chrome、Firefox、Safari、Edge）
   - 测试响应式布局（桌面端和移动端）
   - 测试所有功能是否正常工作

6. **提交更改**
   ```bash
   git add .
   git commit -m "类型: 简短描述"
   ```

7. **推送到您的 Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

8. **创建 Pull Request**
   - 转到原始仓库
   - 点击 "New Pull Request"
   - 选择您的分支
   - 填写 PR 描述

### 提交信息规范

使用清晰的提交信息：

```
类型: 简短描述（不超过50个字符）

详细说明为什么做这个改动以及如何实现的。
可以分多行描述。

相关 Issue: #123
```

**类型包括：**
- `feat`: 新功能
- `fix`: Bug 修复
- `docs`: 文档更新
- `style`: 代码格式（不影响功能）
- `refactor`: 重构
- `perf`: 性能优化
- `test`: 测试相关
- `chore`: 构建过程或辅助工具的变动

### 代码规范

#### HTML
```html
<!-- 使用语义化标签 -->
<section class="card-grid">
    <!-- 正确的缩进（4空格或2空格，保持一致） -->
    <div class="info-card">
        <h3>标题</h3>
    </div>
</section>
```

#### CSS
```css
/* 使用有意义的类名 */
.info-card {
    /* 按逻辑分组属性 */
    /* 布局 */
    display: flex;
    gap: 10px;
    
    /* 外观 */
    background: white;
    border-radius: 6px;
    
    /* 文字 */
    color: #1f2937;
    font-size: 16px;
}
```

#### JavaScript
```javascript
// 使用有意义的变量名
const currentTimeDisplay = document.getElementById('currentTime');

// 添加注释说明复杂逻辑
function calculatePasswords() {
    // 获取并验证输入
    const userSopDate = sopDateInput.value.trim();
    
    // 验证格式
    if (!/^\d{8}$/.test(userSopDate)) {
        alert('请输入有效的SOP时间');
        return;
    }
    
    // ... 计算逻辑
}

// 使用现代 JavaScript 特性
const formatDate = (date) => {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    return `${year}${month}`;
};
```

### Pull Request 检查清单

提交 PR 前，请确认：

- [ ] 代码遵循项目的代码规范
- [ ] 添加了必要的注释
- [ ] 在多个浏览器中测试过
- [ ] 测试了移动端和桌面端
- [ ] 更新了相关文档
- [ ] 提交信息清晰明确

## 📝 文档贡献

文档改进同样重要！您可以：

- 修正拼写或语法错误
- 改进说明的清晰度
- 添加使用示例
- 翻译文档

## 🎯 优先级标签

Issues 和 PRs 可能有以下标签：

- `bug`: 错误或问题
- `enhancement`: 新功能或改进
- `documentation`: 文档相关
- `good first issue`: 适合新手
- `help wanted`: 需要帮助
- `priority-high`: 高优先级
- `priority-low`: 低优先级

## 📞 获取帮助

如有任何问题：

- 查看 [README.md](README.md)
- 搜索现有的 [Issues](https://github.com/your-username/password-calculator/issues)
- 创建新的 Issue 提问

## 📜 许可证

通过贡献，您同意您的贡献将在 [MIT License](LICENSE) 下授权。

---

再次感谢您的贡献！🎉
