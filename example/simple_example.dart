import 'dart:io';

import 'package:docx_template/docx_template.dart';

///
/// 简化版示例：仅测试基本文本替换功能
///
void main() async {
  print('🚀 开始简化示例...\n');

  try {
    // 1. 检查模板文件
    final templateFile = File('template.docx');
    if (!await templateFile.exists()) {
      print('❌ 错误: 找不到模板文件 template.docx');
      return;
    }

    print('📄 加载模板文件...');
    final docx = await DocxTemplate.fromBytes(await templateFile.readAsBytes());
    print('✅ 模板加载成功\n');

    // 2. 显示可用标签
    print('🏷️  模板中的可用标签:');
    final tags = docx.getTags();
    for (var tag in tags) {
      print('   - $tag');
    }
    print('');

    // 3. 构建简单内容（仅使用文本标签）
    print('📝 构建简单内容...');
    Content content = Content();

    // 只使用文本标签，避免复杂结构
    content
      ..add(TextContent("header", "简化示例标题"))
      ..add(TextContent("footer", "简化示例页脚"))
      ..add(TextContent("docname", "简化文档"))
      ..add(TextContent("passport", "DOC-SIMPLE-001"));

    print('✅ 内容构建完成\n');

    // 4. 生成文档
    print('⚙️  生成文档...');
    final docGenerated = await docx.generate(content);

    if (docGenerated == null) {
      print('❌ 错误: 文档生成失败');
      return;
    }

    // 5. 保存文档
    final fileGenerated = File('simple_generated.docx');
    await fileGenerated.writeAsBytes(docGenerated);

    print('✅ 文档生成成功!');
    print('📁 保存位置: ${fileGenerated.path}');
    print('📊 文件大小: ${docGenerated.length} 字节');
    print('\n🎉 简化示例完成!');

  } catch (e, stackTrace) {
    print('❌ 发生错误: $e');
    print('📋 堆栈跟踪:');
    print(stackTrace);
  }
}