import 'dart:io';

import 'package:docx_template/docx_template.dart';

///
/// 增强版示例：加载模板并生成文档
/// 包含错误处理和用户反馈
///
void main() async {
  print('🚀 开始生成文档...\n');

  try {
    // 1. 检查模板文件是否存在
    final templateFile = File('template.docx');
    if (!await templateFile.exists()) {
      print('❌ 错误: 找不到模板文件 template.docx');
      print('请确保 template.docx 文件存在于当前目录');
      return;
    }

    print('📄 加载模板文件...');
    final docx = await DocxTemplate.fromBytes(await templateFile.readAsBytes());
    print('✅ 模板加载成功\n');

    // 2. 检查图片文件是否存在
    File? testImageFile;
    List<int>? testFileContent;

    final imageFile = File('test.jpg');
    if (await imageFile.exists()) {
      print('🖼️  加载图片文件...');
      testFileContent = await imageFile.readAsBytes();
      testImageFile = imageFile;
      print('✅ 图片加载成功\n');
    } else {
      print('⚠️  警告: 找不到图片文件 test.jpg，将跳过图片插入\n');
    }

    // 3. 显示模板中的可用标签
    print('🏷️  模板中的可用标签:');
    final tags = docx.getTags();
    if (tags.isEmpty) {
      print('   - 未找到任何标签');
    } else {
      for (var tag in tags) {
        print('   - $tag');
      }
    }
    print('');

    // 4. 构建文档内容
    print('📝 构建文档内容...');

    // 创建嵌套列表数据
    final listNormal = ['发动机', '变速箱', '底盘'];
    final listBold = ['Engine', 'Gearbox', 'Chassis'];

    final contentList = <Content>[];
    final b = listBold.iterator;

    for (var n in listNormal) {
      b.moveNext();
      final c = PlainContent("value")
        ..add(TextContent("normal", n))
        ..add(TextContent("bold", b.current));
      contentList.add(c);
    }

    // 构建主内容
    Content content = Content();
    content
      ..add(TextContent("header", "docx_template 示例文档"))
      ..add(TextContent("footer", "生成时间: ${DateTime.now().toString()}"))
      ..add(TextContent("docname", "示例报告"))
      ..add(TextContent("passport", "文档编号: DOC-${DateTime.now().millisecondsSinceEpoch}"));

    // 添加表格（如果图片存在）
    if (testImageFile != null && testFileContent != null) {
      content.add(TableContent("table", [
        RowContent()
          ..add(TextContent("key1", "张三"))
          ..add(TextContent("key2", "工程师"))
          ..add(TextContent("key3", "软件开发"))
          ..add(ImageContent('img', testFileContent)),
        RowContent()
          ..add(TextContent("key1", "李四"))
          ..add(TextContent("key2", "经理"))
          ..add(TextContent("key3", "项目管理"))
          ..add(ListContent("tablelist", [
            TextContent("value", "项目A"),
            TextContent("value", "项目B"),
            TextContent("value", "项目C")
          ]))
          ..add(ImageContent('img', testFileContent))
      ]));
      print('✅ 表格内容构建完成');
    }

    // 添加列表
    content
      ..add(ListContent("list", [
        TextContent("value", "主要组件")
          ..add(ListContent("listnested", contentList)),
        TextContent("value", "电子系统"),
        TextContent("value", "安全系统")
      ]))
      ..add(ListContent("plainlist", [
        PlainContent("plainview")
          ..add(TableContent("table", [
            RowContent()
              ..add(TextContent("key1", "王五"))
              ..add(TextContent("key2", "设计师"))
              ..add(TextContent("key3", "UI/UX设计")),
            RowContent()
              ..add(TextContent("key1", "赵六"))
              ..add(TextContent("key2", "测试工程师"))
              ..add(TextContent("key3", "质量保证"))
              ..add(ListContent("tablelist", [
                TextContent("value", "功能测试"),
                TextContent("value", "性能测试")
              ]))
          ])),
        PlainContent("plainview")
          ..add(TableContent("table", [
            RowContent()
              ..add(TextContent("key1", "钱七"))
              ..add(TextContent("key2", "运维工程师"))
              ..add(TextContent("key3", "系统维护"))
              ..add(ListContent("tablelist", [TextContent("value", "服务器管理")])),
            RowContent()
              ..add(TextContent("key1", "孙八"))
              ..add(TextContent("key2", "数据分析师"))
              ..add(TextContent("key3", "业务分析"))
              ..add(ListContent("tablelist", [
                TextContent("value", "数据挖掘"),
                TextContent("value", "报表生成")
              ]))
          ])),
      ]))
      ..add(ListContent("multilineList", [
        PlainContent("multilinePlain")
          ..add(TextContent('multilineText', '第一行内容')),
        PlainContent("multilinePlain")
          ..add(TextContent('multilineText', '第二行内容')),
        PlainContent("multilinePlain")
          ..add(TextContent('multilineText', '第三行内容'))
      ]))
      ..add(TextContent('multilineText2', '多行文本示例\n第二行\n第三行'));

    // 添加图片（如果存在）
    if (testFileContent != null) {
      content.add(ImageContent('img', testFileContent));
    }

    print('✅ 文档内容构建完成\n');

    // 5. 生成文档
    print('⚙️  生成文档...');
    final docGenerated = await docx.generate(content);

    if (docGenerated == null) {
      print('❌ 错误: 文档生成失败');
      return;
    }

    // 6. 保存生成的文档
    final fileGenerated = File('generated_${DateTime.now().millisecondsSinceEpoch}.docx');
    await fileGenerated.writeAsBytes(docGenerated);

    print('✅ 文档生成成功!');
    print('📁 保存位置: ${fileGenerated.path}');
    print('📊 文件大小: ${docGenerated.length} 字节');
    print('\n🎉 完成! 您可以在当前目录找到生成的文档文件。');

  } catch (e) {
    print('❌ 发生错误: $e');
    print('\n💡 可能的解决方案:');
    print('   1. 确保 template.docx 文件存在且格式正确');
    print('   2. 检查模板文件是否包含正确的标签');
    print('   3. 确认您有文件读写权限');
  }
}