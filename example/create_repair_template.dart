import 'dart:io';

///
/// 维修报价单模板创建辅助工具
/// 生成包含标准内容控制标签的模板创建指南
///
void main() {
  print('🔧 维修报价单模板创建辅助工具\n');

  // 生成模板内容
  final templateContent = generateTemplateContent();

  // 生成创建指南
  final creationGuide = generateCreationGuide();

  // 保存到文件
  final templateFile = File('repair_quote_template_content.txt');
  templateFile.writeAsStringSync(templateContent);

  final guideFile = File('repair_template_creation_steps.txt');
  guideFile.writeAsStringSync(creationGuide);

  print('✅ 模板创建文件已生成:');
  print('   📄 repair_quote_template_content.txt - 模板文本内容');
  print('   📄 repair_template_creation_steps.txt - 详细创建步骤');
  print('');

  print('🚀 下一步操作:');
  print('   1. 打开 Microsoft Word');
  print('   2. 复制 repair_quote_template_content.txt 中的内容到新文档');
  print('   3. 按照 repair_template_creation_steps.txt 的步骤添加内容控制标签');
  print('   4. 保存为 repair_template_with_tags.docx');
  print('');

  print('📋 模板预览:');
  print(templateContent);
}

/// 生成模板文本内容
String generateTemplateContent() {
  return '''维修报价确认单

客户单位（甲方）    {unit}    项目名称    {project}
联 系 人    {contanct}    联系电话    {mobile}
维修工期(天)    {date}    编号    {code}

报价明细：
序号    更换配件名称    规格型号    单位    数量    总价（元）
{#list}
{proIndex}    {pjName}    {guige}    {danwei}    {number}    {allPrice}
{/list}

{allLength}    合计    /    次    /    {allMoney}
{allLength1}    人民币大写：    {chineseMoney}

付款方式为： 银行转帐   现金   其它____   本维修报价单完成后5个工作日内甲方需向乙方一次性支付以上维修报价单确认的所有费用(本维修报价确认单一式两份双方各执一份)。

说明：{remark}

付款指定账户：{accountName}
帐号：{account}
开户行：{bank}

甲方：                                                                                                   乙方：{name}

签章：                                                                                                   签章：

甲方代表（签字）：                                                                          乙方代表（签字）：

            年      月      日                                                                          {year}年{month}月{day}日

---
注意：请将上述占位符替换为内容控制标签
---''';
}

/// 生成详细的创建指南
String generateCreationGuide() {
  return '''📋 维修报价单模板创建详细步骤
================================

🎯 目标：创建包含标准内容控制标签的维修报价单模板

🔧 准备工作
1. 打开 Microsoft Word
2. 启用开发者模式：
   - 文件 > 选项 > 自定义功能区
   - 勾选 "开发工具" 复选框
   - 点击确定

📝 创建模板内容
1. 新建 Word 文档
2. 复制 repair_quote_template_content.txt 中的内容到文档
3. 调整格式（字体、间距、表格等）

🏷️ 添加内容控制标签

步骤1：基础信息标签
------------------
对于以下占位符，创建文本类型的内容控制标签：

1. {unit} → 客户单位
   - 选择 "{unit}" 文本
   - 点击开发工具中的 "Aa" 按钮
   - 设置：TAG: text, TITLE: unit

2. {project} → 项目名称
   - 选择 "{project}" 文本
   - 设置：TAG: text, TITLE: project

3. {contanct} → 联系人
   - 选择 "{contanct}" 文本
   - 设置：TAG: text, TITLE: contanct

4. {mobile} → 联系电话
   - 选择 "{mobile}" 文本
   - 设置：TAG: text, TITLE: mobile

5. {date} → 维修工期
   - 选择 "{date}" 文本
   - 设置：TAG: text, TITLE: date

6. {code} → 编号
   - 选择 "{code}" 文本
   - 设置：TAG: text, TITLE: code

7. {name} → 乙方名称
   - 选择 "{name}" 文本
   - 设置：TAG: text, TITLE: name

步骤2：配件列表区域（重要！）
--------------------------
1. 创建列表区域：
   - 选择从 "{#list}" 到 "{/list}" 的整个区域
   - 点击 "Aa" 按钮
   - 设置：TAG: list, TITLE: list

2. 在列表区域内创建行模板：
   - 选择 "{proIndex}" → TAG: text, TITLE: proIndex
   - 选择 "{pjName}" → TAG: text, TITLE: pjName
   - 选择 "{guige}" → TAG: text, TITLE: guige
   - 选择 "{danwei}" → TAG: text, TITLE: danwei
   - 选择 "{number}" → TAG: text, TITLE: number
   - 选择 "{allPrice}" → TAG: text, TITLE: allPrice

步骤3：金额信息标签
------------------
1. {allLength} → 项目数量
   - 设置：TAG: text, TITLE: allLength

2. {allMoney} → 合计金额
   - 设置：TAG: text, TITLE: allMoney

3. {allLength1} → 项目数量
   - 设置：TAG: text, TITLE: allLength1

4. {chineseMoney} → 人民币大写
   - 设置：TAG: text, TITLE: chineseMoney

步骤4：其他信息标签
------------------
1. {remark} → 说明
   - 设置：TAG: text, TITLE: remark

2. {accountName} → 账户名
   - 设置：TAG: text, TITLE: accountName

3. {account} → 账号
   - 设置：TAG: text, TITLE: account

4. {bank} → 开户行
   - 设置：TAG: text, TITLE: bank

5. {year} → 年
   - 设置：TAG: text, TITLE: year

6. {month} → 月
   - 设置：TAG: text, TITLE: month

7. {day} → 日
   - 设置：TAG: text, TITLE: day

✅ 完成检查
1. 删除所有占位符的花括号（如将 {unit} 改为 unit）
2. 保存文档为：repair_template_with_tags.docx
3. 运行验证工具：dart run verify_repair_template.dart

🚀 使用生成的模板
1. 将 repair_template_with_tags.docx 放在 example 目录
2. 运行生成脚本：dart run repair_quote_complete.dart
3. 查看生成的报价单文件

💡 提示
- 列表区域必须正确创建，否则动态配件功能无法工作
- 标签名称必须与代码中的名称完全一致
- 建议先创建简单的标签测试，再创建复杂的列表标签

🎉 完成！您的模板现在可以自动化生成维修报价单了！
''';
}