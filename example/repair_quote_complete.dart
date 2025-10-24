import 'dart:io';

import 'package:docx_template/docx_template.dart';

///
/// 完整维修报价确认单生成示例
/// 支持动态列表、表格和所有占位符替换
///
void main() async {
  print('🔧 完整维修报价确认单生成\n');

  try {
    // 1. 检查模板文件
    final templateFile = File('repairDownload.docx');
    if (!await templateFile.exists()) {
      print('❌ 错误: 找不到维修报价单模板文件 repairDownload.docx');
      print('请先按照指南创建包含内容控制标签的模板');
      return;
    }

    print('📄 加载维修报价单模板...');
    final docx = await DocxTemplate.fromBytes(await templateFile.readAsBytes());
    print('✅ 模板加载成功\n');

    // 2. 显示模板中的可用标签
    print('🏷️  模板中的可用标签:');
    final tags = docx.getTags();
    if (tags.isEmpty) {
      print('   - 未找到内容控制标签');
      print('   - 请按照以下标签名称创建内容控制标签:');
      printTemplateTags();
      return;
    } else {
      for (var tag in tags) {
        print('   - $tag');
      }
    }
    print('');

    // 3. 构建维修报价单内容
    print('📝 构建维修报价单内容...');

    // 创建配件列表数据
    final partsList = <Content>[];
    final partsData = [
      {
        'proIndex': '1',
        'pjName': '网络交换机',
        'guige': '24口千兆',
        'danwei': '台',
        'number': '2',
        'allPrice': '3,600.00'
      },
      {
        'proIndex': '2',
        'pjName': '网线',
        'guige': 'CAT6',
        'danwei': '米',
        'number': '100',
        'allPrice': '800.00'
      },
      {
        'proIndex': '3',
        'pjName': '路由器',
        'guige': '企业级',
        'danwei': '台',
        'number': '1',
        'allPrice': '1,200.00'
      },
    ];

    // 构建配件列表
    for (var part in partsData) {
      final rowContent = PlainContent("list_item")
        ..add(TextContent("proIndex", part['proIndex']!))
        ..add(TextContent("pjName", part['pjName']!))
        ..add(TextContent("guige", part['guige']!))
        ..add(TextContent("danwei", part['danwei']!))
        ..add(TextContent("number", part['number']!))
        ..add(TextContent("allPrice", part['allPrice']!));
      partsList.add(rowContent);
    }

    // 构建主内容
    Content content = Content();

    // 基础信息
    content
      ..add(TextContent("name", "某某科技有限公司")) // 乙方名称
      ..add(TextContent("unit", "某某集团公司"))     // 客户单位（甲方）
      ..add(TextContent("project", "办公楼网络系统维修升级")) // 项目名称
      ..add(TextContent("contanct", "张经理"))       // 联系人
      ..add(TextContent("mobile", "13800138000"))   // 联系电话
      ..add(TextContent("date", "10"))              // 维修工期(天)
      ..add(TextContent("code", "WX-20241024-001")); // 编号

    // 配件列表
    content.add(ListContent("list", partsList));

    // 金额信息
    content
      ..add(TextContent("allLength", "3"))          // 项目数量
      ..add(TextContent("allMoney", "5,600.00"))    // 合计金额
      ..add(TextContent("allLength1", "3"))         // 项目数量（大写前）
      ..add(TextContent("chineseMoney", "伍仟陆佰元整")); // 人民币大写

    // 付款和账户信息
    content
      ..add(TextContent("remark", "本次维修包含设备安装、调试及一年质保服务。如遇特殊情况需延长工期，双方协商解决。"))
      ..add(TextContent("accountName", "某某科技有限公司"))
      ..add(TextContent("account", "6228480402564890018"))
      ..add(TextContent("bank", "中国工商银行某某支行"));

    // 日期信息
    final now = DateTime.now();
    content
      ..add(TextContent("year", now.year.toString()))
      ..add(TextContent("month", now.month.toString()))
      ..add(TextContent("day", now.day.toString()));

    print('✅ 报价单内容构建完成\n');

    // 4. 生成文档
    print('⚙️  生成维修报价单...');
    final docGenerated = await docx.generate(content);

    if (docGenerated == null) {
      print('❌ 错误: 维修报价单生成失败');
      return;
    }

    // 5. 保存生成的文档
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileGenerated = File('complete_repair_quote_$timestamp.docx');
    await fileGenerated.writeAsBytes(docGenerated);

    print('✅ 维修报价单生成成功!');
    print('📁 保存位置: ${fileGenerated.path}');
    print('📊 文件大小: ${docGenerated.length} 字节');

    // 6. 显示生成的内容摘要
    print('\n📋 生成内容摘要:');
    print('   客户信息:');
    print('     - 客户单位: 某某集团公司');
    print('     - 项目名称: 办公楼网络系统维修升级');
    print('     - 联系人: 张经理 (13800138000)');
    print('     - 维修工期: 10天');
    print('     - 编号: WX-20241024-001');
    print('   配件清单 (3项):');
    for (var part in partsData) {
      print('     - ${part['pjName']} (${part['guige']}): ${part['allPrice']}元');
    }
    print('   金额信息:');
    print('     - 合计: 5,600.00元');
    print('     - 大写: 伍仟陆佰元整');
    print('   账户信息:');
    print('     - 账户名: 某某科技有限公司');
    print('     - 账号: 6228480402564890018');
    print('     - 开户行: 中国工商银行某某支行');

    print('\n🎉 维修报价单生成完成!');

  } catch (e, stackTrace) {
    print('❌ 发生错误: $e');
    print('📋 堆栈跟踪:');
    print(stackTrace);

    print('\n💡 解决方案:');
    print('   1. 确保模板文件包含正确的内容控制标签');
    print('   2. 参考下面的标签名称指南创建模板');
    printTemplateTags();
  }
}

/// 打印模板标签创建指南
void printTemplateTags() {
  print('\n📝 内容控制标签创建指南:');
  print('   请在 Microsoft Word 中为以下占位符创建内容控制标签:');
  print('');
  print('   📍 基础信息:');
  print('     - {name}        → TAG: text, TITLE: name        (乙方名称)');
  print('     - {unit}        → TAG: text, TITLE: unit        (客户单位)');
  print('     - {project}     → TAG: text, TITLE: project     (项目名称)');
  print('     - {contanct}    → TAG: text, TITLE: contanct    (联系人)');
  print('     - {mobile}      → TAG: text, TITLE: mobile      (联系电话)');
  print('     - {date}        → TAG: text, TITLE: date        (维修工期)');
  print('     - {code}        → TAG: text, TITLE: code        (编号)');
  print('');
  print('   📍 配件列表 (重要!):');
  print('     - {#list}...{/list} → TAG: list, TITLE: list');
  print('       在列表区域内为以下占位符创建标签:');
  print('       - {proIndex}  → TAG: text, TITLE: proIndex  (序号)');
  print('       - {pjName}    → TAG: text, TITLE: pjName    (配件名称)');
  print('       - {guige}     → TAG: text, TITLE: guige     (规格型号)');
  print('       - {danwei}    → TAG: text, TITLE: danwei    (单位)');
  print('       - {number}    → TAG: text, TITLE: number    (数量)');
  print('       - {allPrice}  → TAG: text, TITLE: allPrice  (总价)');
  print('');
  print('   📍 金额信息:');
  print('     - {allLength}   → TAG: text, TITLE: allLength   (项目数量)');
  print('     - {allMoney}    → TAG: text, TITLE: allMoney    (合计金额)');
  print('     - {allLength1}  → TAG: text, TITLE: allLength1  (项目数量)');
  print('     - {chineseMoney} → TAG: text, TITLE: chineseMoney (人民币大写)');
  print('');
  print('   📍 其他信息:');
  print('     - {remark}      → TAG: text, TITLE: remark      (说明)');
  print('     - {accountName} → TAG: text, TITLE: accountName (账户名)');
  print('     - {account}     → TAG: text, TITLE: account     (账号)');
  print('     - {bank}        → TAG: text, TITLE: bank        (开户行)');
  print('     - {year}        → TAG: text, TITLE: year        (年)');
  print('     - {month}       → TAG: text, TITLE: month       (月)');
  print('     - {day}         → TAG: text, TITLE: day         (日)');
  print('');
  print('   💡 创建步骤:');
  print('     1. 在 Word 中启用开发者模式');
  print('     2. 选择占位符文本');
  print('     3. 点击开发工具中的 "Aa" 按钮');
  print('     4. 设置 TAG 和 TITLE（如上所示）');
  print('     5. 对于列表区域，先创建 list 标签，再在区域内创建子标签');
}