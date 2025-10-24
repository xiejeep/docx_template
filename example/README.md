# docx_template 示例项目

这是一个展示如何使用 `docx_template` Dart/Flutter 插件生成 Word 文档的完整示例项目。

## 🚀 快速开始

### 方法一：使用运行脚本（推荐）

```bash
# 给脚本添加执行权限（仅第一次需要）
chmod +x run_example.sh

# 运行示例
./run_example.sh
```

### 方法二：手动运行

```bash
# 1. 获取依赖
dart pub get

# 2. 运行示例程序
dart run main_enhanced.dart
```

## 📁 项目结构

```
example/
├── main.dart                 # 基础示例代码
├── main_enhanced.dart        # 增强版示例代码（推荐）
├── pubspec.yaml              # 项目依赖配置
├── template.docx             # Word 模板文件
├── test.jpg                  # 示例图片
├── run_example.sh            # 运行脚本
├── TEMPLATE_INSTRUCTIONS.md  # 模板创建说明
└── README.md                 # 本文件
```

## 🛠️ 功能特性

示例项目展示了以下功能：

### 1. 基础文本替换
- 替换文档标题、页脚、文档名称
- 插入护照/编号信息

### 2. 表格生成
- 创建包含文本、图片的表格
- 表格内嵌套列表
- 多行表格数据

### 3. 列表处理
- 单级列表
- 嵌套列表
- 多级列表结构

### 4. 图片插入
- 在文档中插入图片
- 在表格中插入图片

### 5. 多行文本
- 处理多行文本内容
- 自动换行支持

## 📋 模板要求

要正常运行示例，您需要：

1. **模板文件**：`template.docx` 包含正确的内容控制标签
2. **标签类型**：
   - `text` - 文本字段
   - `table` - 表格
   - `list` - 列表
   - `plain` - 内容块
   - `img` - 图片

### 模板创建

如果您没有模板文件，请：

1. 查看 `TEMPLATE_INSTRUCTIONS.md` 获取详细创建说明
2. 或从项目根目录复制现有模板：
   ```bash
   cp ../template.docx .
   cp ../test.jpg .
   ```

## 🔧 自定义使用

### 修改示例数据

编辑 `main_enhanced.dart` 文件中的内容部分：

```dart
// 修改文本内容
content.add(TextContent("header", "您的自定义标题"));

// 修改表格数据
content.add(TableContent("table", [
  RowContent()
    ..add(TextContent("key1", "自定义姓名"))
    ..add(TextContent("key2", "自定义职位"))
]));
```

### 在 Flutter 项目中使用

如果您想在 Flutter 项目中使用：

```dart
import 'package:flutter/services.dart';
import 'package:docx_template/docx_template.dart';

// 从 assets 加载模板
final data = await rootBundle.load('assets/template.docx');
final bytes = data.buffer.asUint8List();
final docx = await DocxTemplate.fromBytes(bytes);
```

## 🐛 故障排除

### 常见问题

1. **模板文件不存在**
   - 确保 `template.docx` 文件在示例目录中
   - 检查文件路径是否正确

2. **依赖获取失败**
   - 运行 `dart pub get` 重新获取依赖
   - 检查网络连接

3. **标签不匹配**
   - 使用 `docx.getTags()` 查看模板中的可用标签
   - 确保代码中的标签名称与模板一致

4. **图片插入失败**
   - 确保 `test.jpg` 文件存在
   - 检查图片文件格式是否支持

### 调试信息

增强版示例会显示：
- 模板加载状态
- 可用标签列表
- 内容构建进度
- 生成文件信息

## 📚 相关链接

- [docx_template 主项目](https://github.com/PavelS0/docx_template_dart)
- [Dart 官方文档](https://dart.dev/)
- [Flutter 官方文档](https://flutter.dev/)

## 📄 许可证

本项目基于 MIT 许可证开源。

---

**享受使用 docx_template 生成文档的乐趣！** 🎉