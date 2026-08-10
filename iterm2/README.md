# iTerm2 配置 - One Dark Pro (散光优化版)

> 专为长时间编码和 Claude Code 终端优化的 iTerm2 配置

## 快速开始

```
iTerm2 → Settings → General → Preferences
✅ Load preferences from a custom folder or URL
📁 选择: ~/Documents/dotfiles/iterm2
✅ Save changes to folder when iTerm2 quits
```

运行仓库根目录的 `./sync.sh`，将 `OneDarkPro.json` 链接到 iTerm2 的
`DynamicProfiles` 目录。iTerm2 会自动重载 Profile；全局偏好仍从上述
自定义目录读取。

## 配置概览

| 配置项 | 值 | 说明 |
|--------|-----|------|
| 主题 | One Dark Pro - 散光优化版 | 深色护眼 |
| 字体 | JetBrains Mono 19pt | 等宽字体 |
| 行距 | 1.25 | 提高可读性 |
| **光标** | **Vertical Bar (竖线)** | **现代风格，不遮挡文字** |
| 光标颜色 | #7DCFFF | 亮蓝色，高对比度 |
| 窗口 | 120 x 50 | 适合主力开发窗口 |
| 历史 | 50000 行 | AI 长输出友好 |
| 透明度 | 0% | 完全不透明 |

## 详细配置文档

📖 **[CONFIG.md](./CONFIG.md)** - 完整的配置说明和更新指南

### 包含内容

- 所有配置项的详细说明
- 颜色配置和对比度优化
- 配置文件映射和更新流程
- 变更历史记录

## 配色方案

### 基础颜色

```
背景: #282c34 (深灰)
前景: #abb2bf (浅灰)
光标: #7DCFFF (亮蓝色 - 提高对比度)
选择: #3e4451
```

### ANSI 颜色

| 颜色 | Hex | 说明 |
|------|-----|------|
| Black | #3e4451 | |
| Red | #e06c75 | |
| Green | #98c379 | |
| Yellow | #e5c07b | |
| **Blue** | **#7DCFFF** | **更亮以提高可读性** |
| Magenta | #c678dd | |
| Cyan | #56b6c2 | |
| White | #abb2bf | |

## 快捷键

| 快捷键 | 功能 |
|--------|------|
| `Ctrl+\`` | 快速呼出 iTerm2 窗口 |
| `Cmd+T` | 新建标签 |
| `Cmd+W` | 关闭标签 |
| `Cmd+D` | 垂直分屏 |
| `Cmd+Shift+D` | 水平分屏 |

## 应用配色

1. iTerm2 → Settings → Profiles → Colors
2. 右下角 "Color Presets..." → Import...
3. 选择 `OneDarkPro.itermcolors`
4. 再次点击 "Color Presets..." → 选择 "One Dark Pro"

## 散光优化说明

本配置专为散光用户优化：

1. **行距 1.25** - 增加行间距，减少视觉疲劳
2. **对比度 6:1+** - 符合 WCAG AA+ 标准
3. **完全不透明背景** - 避免背景干扰
4. **亮蓝色光标** - 更易定位，与蓝色输出区分
5. **JetBrains Mono** - 字符区分度高，减少辨识错误

## 更新配置

```bash
# 编辑配置文件
vim ~/Documents/dotfiles/iterm2/OneDarkPro.json

# 重启 iTerm2 或等待自动重载

# 提交变更
cd ~/Documents/dotfiles
git add iterm2/
git commit -m "iterm2: update configuration"
```

## 文件结构

```
~/Documents/dotfiles/iterm2/
├── com.googlecode.iterm2.plist    # 主配置文件
├── OneDarkPro.json                # 动态 Profile (自动重载)
├── OneDarkPro.itermcolors         # 颜色预设
├── CONFIG.md                      # 详细配置文档
└── README.md                      # 本文件
```
