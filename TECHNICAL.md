# 🔧 技术文档

密码计算器的技术实现细节和架构说明。

---

## 📋 目录

- [技术栈](#技术栈)
- [项目架构](#项目架构)
- [核心算法](#核心算法)
- [代码结构](#代码结构)
- [浏览器兼容性](#浏览器兼容性)
- [性能优化](#性能优化)
- [安全考虑](#安全考虑)

---

## 💻 技术栈

### 前端技术
- **HTML5** - 页面结构
- **CSS3** - 样式设计
  - Flexbox 布局
  - Grid 布局
  - CSS 变量
  - 渐变背景
- **JavaScript (ES6+)** - 交互逻辑
  - 原生 DOM 操作
  - 事件处理
  - 日期处理

### 特点
- ✅ 零依赖 - 无需任何外部库
- ✅ 纯静态 - 无需服务器
- ✅ 响应式 - 适配所有设备
- ✅ 离线可用 - 下载后可离线使用

---

## 🏗️ 项目架构

### 文件结构
```
password-calculator/
│
├── index.html              # 主HTML文件（包含CSS和JS）
│
├── docs/                   # 文档目录
│   ├── USER_GUIDE.md      # 用户指南
│   └── TECHNICAL.md       # 技术文档
│
├── .github/               # GitHub配置
│   ├── workflows/         # Actions工作流
│   └── ISSUE_TEMPLATE/    # Issue模板
│
└── history版本/            # 历史版本
```

### 单文件架构
项目采用单HTML文件架构：
```html
<!DOCTYPE html>
<html>
  <head>
    <style>
      /* 所有CSS样式 */
    </style>
  </head>
  <body>
    <!-- HTML结构 -->
    <script>
      // 所有JavaScript逻辑
    </script>
  </body>
</html>
```

**优点：**
- 部署简单，无需构建
- 易于分发和使用
- 减少HTTP请求
- 适合离线使用

---

## 🧮 核心算法

### 1. 时间格式化

#### 当前时间格式化 (MMDDHH)
```javascript
function formatCurrentTime(date) {
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hour = String(date.getHours()).padStart(2, '0');
    return `${month}${day}${hour}`;
}
```

**说明：**
- `getMonth()` 返回 0-11，需要 +1
- `padStart(2, '0')` 确保两位数格式
- 返回格式：MMDDHH（例如：012715）

#### SOP时间验证
```javascript
function validateSopDate(sopDate) {
    // 验证格式：8位数字
    if (!/^\d{8}$/.test(sopDate)) {
        return false;
    }
    
    // 提取年月日
    const year = parseInt(sopDate.substr(0, 4));
    const month = parseInt(sopDate.substr(4, 2)) - 1;
    const day = parseInt(sopDate.substr(6, 2));
    
    // 验证日期有效性
    const date = new Date(year, month, day);
    return date.getFullYear() === year && 
           date.getMonth() === month && 
           date.getDate() === day;
}
```

### 2. 密码计算算法

#### 基础计算流程
```javascript
// 1. 获取输入
const sopNumber = parseInt(sopDate, 10);        // SOP时间转数字
const currentNumber = parseInt(currentTime, 10); // 当前时间转数字
const currentHour = new Date().getHours();      // 当前小时

// 2. 计算乘积
const product = sopNumber * currentNumber;

// 3. 减去小时（如需要）
const adjusted = product - currentHour;

// 4. 取最后6位
const password = String(adjusted).slice(-6).padStart(6, '0');
```

#### 具体实现

##### 工程模式动态密码
```javascript
function calculateFactoryPassword(sopDate, currentTime, currentHour) {
    const sopNumber = parseInt(sopDate, 10);
    const currentNumber = parseInt(currentTime, 10);
    
    // SOP × 当前时间
    const product = sopNumber * currentNumber;
    
    // 减去当前小时
    const result = product - currentHour;
    
    // 取最后6位，不足补0
    return String(result).padStart(6, '0').slice(-6);
}
```

##### 8155&8255加密区动态密码
```javascript
function calculateDynamicPassword(sopDate, currentTime) {
    const sopNumber = parseInt(sopDate, 10);
    const currentNumber = parseInt(currentTime, 10);
    
    // SOP × 当前时间
    const product = sopNumber * currentNumber;
    
    // 取最后6位
    return String(product).slice(-6).padStart(6, '0');
}
```

##### 8255新版/旧版动态密码
```javascript
function calculate8255Password(sopDate, currentTime, currentHour) {
    const sopNumber = parseInt(sopDate, 10);
    const currentNumber = parseInt(currentTime, 10);
    
    // SOP × 当前时间 - 当前小时
    const result = sopNumber * currentNumber - currentHour;
    
    // 取最后6位
    return String(result).slice(-6).padStart(6, '0');
}
```

### 3. 自动更新机制

```javascript
function setupAutoUpdate() {
    // 立即计算一次
    calculatePasswords();
    
    // 计算到下一小时的毫秒数
    const now = new Date();
    const nextHour = new Date(now);
    nextHour.setHours(now.getHours() + 1);
    nextHour.setMinutes(0);
    nextHour.setSeconds(0);
    nextHour.setMilliseconds(0);
    
    const msToNextHour = nextHour - now;
    
    // 在下一小时时执行
    setTimeout(() => {
        calculatePasswords();
        // 之后每小时执行一次
        setInterval(calculatePasswords, 60 * 60 * 1000);
    }, msToNextHour);
}
```

**工作原理：**
1. 页面加载时立即计算一次
2. 计算到下一个整点的时间间隔
3. 使用 `setTimeout` 等待到整点
4. 整点时执行计算并启动 `setInterval`
5. 之后每小时自动执行

---

## 📦 代码结构

### DOM 元素缓存
```javascript
// 缓存所有需要频繁访问的DOM元素
const sopDateInput = document.getElementById('sopDate');
const calculateBtn = document.getElementById('calculateBtn');
const currentTimeDisplay = document.getElementById('currentTime');
// ... 更多元素
```

**好处：**
- 减少DOM查询次数
- 提高性能
- 代码更清晰

### 状态管理
```javascript
// 日期选择器状态
const dateStates = {
    sopDate: {
        selectedDate: new Date(2025, 8, 30),
        currentDisplayMonth: new Date(2025, 8, 30)
    },
    chip8255OldSopDate: {
        selectedDate: new Date(2025, 4, 30),
        currentDisplayMonth: new Date(2025, 4, 30)
    }
};
```

### 事件处理

#### 事件委托
```javascript
// 为所有日期按钮添加事件监听
calendarIconBtns.forEach(btn => {
    btn.addEventListener('click', handleCalendarClick);
});
```

#### 输入验证
```javascript
// 实时验证输入
sopDateInput.addEventListener('input', (e) => {
    // 只允许数字
    e.target.value = e.target.value.replace(/\D/g, '');
    // 限制最大长度
    if (e.target.value.length > 8) {
        e.target.value = e.target.value.slice(0, 8);
    }
});
```

---

## 🌐 浏览器兼容性

### 目标浏览器
- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+

### 使用的现代特性
```javascript
// ES6+ 特性
const arrow = () => {}              // 箭头函数
const { year, month } = date;       // 解构赋值
const str = `${year}-${month}`;     // 模板字符串
const arr = [...oldArr];            // 展开运算符

// DOM API
document.querySelector()            // 查询选择器
element.classList.add()             // 类名操作
element.addEventListener()          // 事件监听
```

### Polyfill 需求
本项目**不需要** Polyfill，因为：
- 只使用了广泛支持的标准API
- 不支持旧版IE浏览器
- 目标用户使用现代浏览器

---

## ⚡ 性能优化

### 1. DOM 操作优化
```javascript
// ❌ 不好的做法：频繁操作DOM
for (let i = 0; i < 100; i++) {
    container.appendChild(createDay(i));
}

// ✅ 好的做法：批量操作
const fragment = document.createDocumentFragment();
for (let i = 0; i < 100; i++) {
    fragment.appendChild(createDay(i));
}
container.appendChild(fragment);
```

### 2. 事件处理优化
```javascript
// ✅ 使用事件委托
document.addEventListener('click', (e) => {
    if (e.target.classList.contains('day-btn')) {
        handleDayClick(e.target);
    }
});
```

### 3. 计算缓存
```javascript
// 缓存DOM元素
const elements = {
    sopDate: document.getElementById('sopDate'),
    // ... 其他元素
};

// 缓存计算结果
let lastCalculatedTime = '';
function calculateIfNeeded(currentTime) {
    if (currentTime === lastCalculatedTime) return;
    lastCalculatedTime = currentTime;
    // 执行计算
}
```

### 4. CSS 性能
```css
/* 使用 transform 代替 position */
.calendar {
    transform: translateY(8px);  /* ✅ GPU加速 */
    /* top: 8px; */              /* ❌ 触发重排 */
}

/* 使用 will-change 提示浏览器 */
.day-btn:hover {
    will-change: background-color;
}
```

---

## 🔒 安全考虑

### 1. 输入验证
```javascript
// 严格验证输入格式
function validateInput(value) {
    // 只允许8位数字
    if (!/^\d{8}$/.test(value)) {
        return false;
    }
    
    // 验证日期合法性
    const year = parseInt(value.substr(0, 4));
    const month = parseInt(value.substr(4, 2));
    const day = parseInt(value.substr(6, 2));
    
    if (month < 1 || month > 12) return false;
    if (day < 1 || day > 31) return false;
    
    return true;
}
```

### 2. XSS 防护
```javascript
// 使用 textContent 而不是 innerHTML
element.textContent = userInput;  // ✅ 安全
// element.innerHTML = userInput; // ❌ 危险
```

### 3. 数据隔离
```javascript
// 本地计算，不发送数据到服务器
function calculatePasswords() {
    // 所有计算都在客户端进行
    // 不涉及网络请求
}
```

### 4. 无敏感数据存储
- 不使用 localStorage
- 不使用 Cookie
- 页面关闭后数据自动清除

---

## 🧪 测试建议

### 单元测试
```javascript
// 测试密码计算
describe('calculateDynamicPassword', () => {
    it('should calculate correct password', () => {
        const result = calculateDynamicPassword('20250930', '012715');
        expect(result).toBe('693450');
    });
    
    it('should pad zeros for short results', () => {
        const result = calculateDynamicPassword('00000001', '000001');
        expect(result).toBe('000001');
    });
});
```

### 集成测试
```javascript
// 测试完整流程
describe('Password Calculator', () => {
    it('should calculate all passwords when button clicked', () => {
        // 1. 设置SOP时间
        sopDateInput.value = '20250930';
        
        // 2. 点击计算按钮
        calculateBtn.click();
        
        // 3. 验证结果
        expect(dynamicPasswordDisplay.textContent).not.toBe('------');
    });
});
```

### 浏览器测试
- 在 Chrome、Firefox、Safari、Edge 中手动测试
- 测试移动端视图（响应式）
- 测试不同屏幕尺寸

---

## 📊 性能指标

### 目标性能
- **首次内容绘制 (FCP)**: < 1s
- **最大内容绘制 (LCP)**: < 2.5s
- **首次输入延迟 (FID)**: < 100ms
- **累积布局偏移 (CLS)**: < 0.1

### 文件大小
- **HTML + CSS + JS**: ~50KB
- **Gzip 压缩后**: ~15KB

---

## 🔄 未来优化方向

### 计划中的技术改进
1. **PWA 支持**
   - 添加 Service Worker
   - 支持离线缓存
   - 可安装到桌面

2. **主题系统**
   - CSS 变量
   - 深色模式
   - 自定义主题

3. **国际化**
   - i18n 支持
   - 多语言切换

4. **打包优化**
   - 代码分割
   - 懒加载
   - Tree shaking

---

## 📚 参考资源

### Web 标准
- [MDN Web Docs](https://developer.mozilla.org/)
- [W3C Standards](https://www.w3.org/standards/)
- [ECMAScript Specification](https://tc39.es/ecma262/)

### 最佳实践
- [Google Web Fundamentals](https://developers.google.com/web/fundamentals)
- [Web.dev](https://web.dev/)
- [JavaScript.info](https://javascript.info/)

---

最后更新：2025-01-27
版本：1.5.0
