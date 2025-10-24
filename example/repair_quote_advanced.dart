import 'dart:io';

import 'package:docx_template/docx_template.dart';

///
/// 高级维修报价确认单测试
/// 尝试不同的占位符格式和标签名称
///
void main() async {
  print('🔧 高级维修报价确认单生成测试\n');

  try {
    // 1. 检查模板文件
    final templateFile = File('repairDownload.docx');
    if (!await templateFile.exists()) {
      print('❌ 错误: 找不到维修报价单模板文件 repairDownload.docx');
      return;
    }

    print('📄 加载维修报价单模板...');
    final docx = await DocxTemplate.fromBytes(await templateFile.readAsBytes());
    print('✅ 模板加载成功\n');

    // 2. 显示模板中的可用标签
    print('🏷️  模板中的可用标签:');
    final tags = docx.getTags();
    if (tags.isEmpty) {
      print('   - 未找到标准内容控制标签');
      print('   - 可能使用的是文本占位符格式');
    } else {
      for (var tag in tags) {
        print('   - $tag');
      }
    }
    print('');

    // 3. 尝试不同的标签名称组合
    print('🔍 尝试不同的标签名称...');

    Content content = Content();

    // 方案1: 使用您提供的占位符名称（去掉花括号）
    print('   方案1: 使用原始占位符名称');
    content
      ..add(TextContent("name", "维修报价确认单"))
      ..add(TextContent("unit", "某某科技有限公司"))
      ..add(TextContent("project", "办公楼网络系统维修"))
      ..add(TextContent("contanct", "李四"))
      ..add(TextContent("mobile", "13800138000"))
      ..add(TextContent("date", "15"))
      ..add(TextContent("code", "WX-20241024-001"));

    // 方案2: 尝试常见的标签名称
    print('   方案2: 尝试常见标签名称');
    content
      ..add(TextContent("客户单位", "某某科技有限公司"))
      ..add(TextContent("项目名称", "办公楼网络系统维修"))
      ..add(TextContent("联系人", "李四"))
      ..add(TextContent("联系电话", "13800138000"))
      ..add(TextContent("维修工期", "15"))
      ..add(TextContent("编号", "WX-20241024-001"));

    // 方案3: 尝试英文标签名称
    print('   方案3: 尝试英文标签名称');
    content
      ..add(TextContent("customer", "某某科技有限公司"))
      ..add(TextContent("project_name", "办公楼网络系统维修"))
      ..add(TextContent("contact_person", "李四"))
      ..add(TextContent("phone", "13800138000"))
      ..add(TextContent("duration", "15"))
      ..add(TextContent("number", "WX-20241024-001"));

    print('✅ 多种标签方案构建完成\n');

    // 4. 生成文档
    print('⚙️  生成维修报价单...');
    final docGenerated = await docx.generate(content);

    if (docGenerated == null) {
      print('❌ 错误: 维修报价单生成失败');
      return;
    }

    // 5. 保存生成的文档
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileGenerated = File('repair_quote_advanced_$timestamp.docx');
    await fileGenerated.writeAsBytes(docGenerated);

    print('✅ 维修报价单生成成功!');
    print('📁 保存位置: ${fileGenerated.path}');
    print('📊 文件大小: ${docGenerated.length} 字节');

    // 6. 比较文件大小
    final originalSize = templateFile.lengthSync();
    final generatedSize = docGenerated.length;
    print('📈 文件大小比较:');
    print('   - 原始模板: $originalSize 字节');
    print('   - 生成文档: $generatedSize 字节');
    print('   - 大小变化: ${generatedSize - originalSize} 字节');

    print('\n📋 尝试替换的内容:');
    print('   - 维修报价确认单: 维修报价确认单');
    print('   - 客户单位（甲方）: 某某科技有限公司');
    print('   - 项目名称: 办公楼网络系统维修');
    print('   - 联系人: 李四');
    print('   - 联系电话: 13800138000');
    print('   - 维修工期(天): 15');
    print('   - 编号: WX-20241024-001');

    print('\n💡 说明:');
    print('   如果文件大小变化不大，可能模板使用的是文本占位符而非内容控制标签');
    print('   这种情况下需要使用其他方法（如字符串替换）来处理');
    print('\n🎉 测试完成!');

  } catch (e, stackTrace) {
    print('❌ 发生错误: $e');
    print('📋 堆栈跟踪:');
    print(stackTrace);
  }
}