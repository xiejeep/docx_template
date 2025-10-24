import 'dart:io';

import 'package:docx_template/docx_template.dart';

///
/// 维修报价单模板验证工具
/// 检查模板是否包含所有必需的内容控制标签
///
void main() async {
  print('🔍 维修报价单模板验证工具\n');

  // 定义所有必需的标签
  final requiredTags = {
    '基础信息': ['name', 'unit', 'project', 'contanct', 'mobile', 'date', 'code'],
    '配件列表': ['list'], // 列表主标签
    '列表项': ['proIndex', 'pjName', 'guige', 'danwei', 'number', 'allPrice'],
    '金额信息': ['allLength', 'allMoney', 'allLength1', 'chineseMoney'],
    '其他信息': ['remark', 'accountName', 'account', 'bank', 'year', 'month', 'day'],
  };

  try {
    // 检查模板文件
    final templateFile = File('repairDownload.docx');
    if (!await templateFile.exists()) {
      print('❌ 错误: 找不到模板文件 repairDownload.docx');
      print('请将包含内容控制标签的模板文件放在当前目录');
      return;
    }

    print('📄 加载模板文件...');
    final docx = await DocxTemplate.fromBytes(await templateFile.readAsBytes());
    print('✅ 模板加载成功\n');

    // 获取模板中的实际标签
    final actualTags = docx.getTags();

    print('🏷️  模板中检测到的标签 (${actualTags.length}个):');
    for (var tag in actualTags) {
      print('   - $tag');
    }
    print('');

    // 验证标签完整性
    print('✅ 标签完整性检查:');

    bool allPassed = true;

    for (var category in requiredTags.entries) {
      final categoryName = category.key;
      final tagsInCategory = category.value;

      print('\n   $categoryName:');

      for (var requiredTag in tagsInCategory) {
        if (actualTags.contains(requiredTag)) {
          print('     ✅ $requiredTag');
        } else {
          print('     ❌ $requiredTag (缺失)');
          allPassed = false;
        }
      }
    }

    print('');

    if (allPassed) {
      print('🎉 恭喜！模板包含所有必需的标签，可以正常使用！');
      print('\n🚀 下一步: 运行生成脚本');
      print('   dart run repair_quote_complete.dart');
    } else {
      print('⚠️  模板缺少一些必需的标签');
      print('\n🔧 解决方案:');
      print('   1. 参考 REPAIR_TEMPLATE_CREATION.md 创建缺失的标签');
      print('   2. 确保在 Word 中正确设置了 TAG 和 TITLE');
      print('   3. 特别注意列表区域的标签创建');
      print('   4. 重新运行此验证工具检查');
    }

    // 显示额外的标签（如果有）
    final extraTags = actualTags.where((tag) {
      return !requiredTags.values.any((category) => category.contains(tag));
    }).toList();

    if (extraTags.isNotEmpty) {
      print('\n📝 额外的标签:');
      for (var extraTag in extraTags) {
        print('   - $extraTag');
      }
    }

  } catch (e) {
    print('❌ 发生错误: $e');
    print('\n💡 可能的原因:');
    print('   1. 模板文件损坏');
    print('   2. 模板不包含内容控制标签');
    print('   3. 文件格式不正确');
  }
}