# 🚀 维修报价单快速启动指南

## 📋 文件清单

已为您创建以下文件：

### 核心文件
- `repair_quote_complete.dart` - 完整生成脚本
- `verify_repair_template.dart` - 模板验证工具
- `create_repair_template.dart` - 模板创建辅助工具

### 模板创建文件
- `repair_quote_template_content.txt` - 模板文本内容
- `repair_template_creation_steps.txt` - 详细创建步骤

### 指南文档
- `REPAIR_TEMPLATE_CREATION.md` - 完整创建指南
- `QUICK_START.md` - 本快速启动指南

## 🎯 快速开始（3步）

### 步骤1: 创建模板
1. 打开 Microsoft Word
2. 复制 `repair_quote_template_content.txt` 内容到新文档
3. 按照 `repair_template_creation_steps.txt` 添加内容控制标签
4. 保存为 `repair_template_with_tags.docx`

### 步骤2: 验证模板
```bash
# 将模板文件放在 example 目录
cp repair_template_with_tags.docx example/

# 验证模板
cd example
dart run verify_repair_template.dart
```

### 步骤3: 生成报价单
```bash
# 生成报价单
dart run repair_quote_complete.dart
```

## 🔧 使用 FVM

如果您使用 FVM：

```bash
# 使用 FVM 运行
fvm dart run repair_quote_complete.dart

# 或者切换到项目目录后直接使用 dart
cd /Users/jmspay/Downloads/docx_template_dart-master/example
fvm dart run repair_quote_complete.dart
```

## 💡 关键标签

**必须创建的标签**:
- `unit`, `project`, `contanct`, `mobile`, `date`, `code`, `name`
- `list` (配件列表区域)
- `proIndex`, `pjName`, `guige`, `danwei`, `number`, `allPrice` (列表内标签)

## 🛠️ 故障排除

### 常见问题
1. **标签不显示**: 确保在 Word 中正确设置了 TAG 和 TITLE
2. **列表不工作**: 确保正确创建了 list 标签和内部标签
3. **生成失败**: 运行验证工具检查标签完整性

### 验证命令
```bash
# 检查标签
dart run verify_repair_template.dart

# 测试生成
dart run repair_quote_complete.dart
```

## 📞 帮助资源

- 详细指南: `REPAIR_TEMPLATE_CREATION.md`
- 模板内容: `repair_quote_template_content.txt`
- 创建步骤: `repair_template_creation_steps.txt`

---

**开始创建您的第一个自动化维修报价单吧！** 🎉