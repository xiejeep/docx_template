# 维修报价单模板创建详细指南

## 🎯 针对您的模板的完整解决方案

基于您的模板内容，以下是完整的内容控制标签转换方案。

## 📋 原始模板占位符映射

### 基础信息区域
```
{name}        → 乙方名称
{unit}        → 客户单位（甲方）
{project}     → 项目名称
{contanct}    → 联系人
{mobile}      → 联系电话
{date}        → 维修工期(天)
{code}        → 编号
```

### 配件列表区域（重要！）
```
{#list}...{/list}  → 整个配件列表区域

在列表区域内：
{proIndex}    → 序号
{pjName}      → 更换配件名称
{guige}       → 规格型号
{danwei}      → 单位
{number}      → 数量
{allPrice}    → 总价（元）
```

### 金额汇总区域
```
{allLength}   → 项目数量（表格中）
{allMoney}    → 合计金额
{allLength1}  → 项目数量（大写前）
{chineseMoney} → 人民币大写
```

### 其他信息
```
{remark}      → 说明
{accountName} → 付款指定账户
{account}     → 帐号
{bank}        → 开户行
{year}        → 年
{month}       → 月
{day}         → 日
```

## 🔧 具体创建步骤

### 步骤1: 准备模板文件
1. 复制您的 `repairDownload.docx` 文件
2. 重命名为 `repair_template_with_tags.docx`
3. 在 Microsoft Word 中打开

### 步骤2: 启用开发者模式
- 文件 > 选项 > 自定义功能区
- 勾选 "开发工具" 复选框
- 点击确定

### 步骤3: 创建内容控制标签

#### 3.1 基础信息标签
对于每个基础信息占位符：
1. 选择占位符文本（如 `{name}`）
2. 点击开发工具中的 "Aa" 按钮
3. 设置：
   - **TAG**: `text`
   - **TITLE**: 对应的标签名称（如 `name`）

#### 3.2 配件列表标签（关键步骤）
1. **创建列表区域**:
   - 选择整个配件列表区域（从 `{#list}` 到 `{/list}`）
   - 点击 "Aa" 按钮
   - 设置：
     - **TAG**: `list`
     - **TITLE**: `list`

2. **创建列表项模板**:
   - 在列表区域内，创建一行作为模板
   - 为每个占位符创建内容控制标签：
     - `{proIndex}` → TAG: `text`, TITLE: `proIndex`
     - `{pjName}` → TAG: `text`, TITLE: `pjName`
     - `{guige}` → TAG: `text`, TITLE: `guige`
     - `{danwei}` → TAG: `text`, TITLE: `danwei`
     - `{number}` → TAG: `text`, TITLE: `number`
     - `{allPrice}` → TAG: `text`, TITLE: `allPrice`

#### 3.3 其他标签
按照同样的方法为所有剩余的占位符创建标签。

### 步骤4: 验证模板
创建完成后，使用以下代码验证：

```bash
cd example
dart run repair_quote_complete.dart
```

如果显示所有标签，说明创建成功！

## 🚀 使用代码

创建好模板后，使用 `repair_quote_complete.dart` 脚本生成报价单：

```bash
# 确保模板文件在 example 目录中
dart run repair_quote_complete.dart
```

## 💡 高级功能

### 动态配件列表
代码支持动态生成任意数量的配件项：

```dart
// 添加更多配件
partsData.add({
  'proIndex': '4',
  'pjName': '光纤模块',
  'guige': 'SFP+',
  'danwei': '个',
  'number': '4',
  'allPrice': '1,200.00'
});
```

### 自动金额计算
您可以扩展代码来自动计算总金额：

```dart
// 自动计算总金额
double total = 0;
for (var part in partsData) {
  total += double.parse(part['allPrice']!.replaceAll(',', ''));
}
content.add(TextContent("allMoney", total.toStringAsFixed(2)));
```

## 🛠️ 故障排除

### 常见问题
1. **标签不显示**: 确保启用了开发者模式并正确设置了 TAG 和 TITLE
2. **列表不工作**: 确保正确创建了 list 标签和内部的文本标签
3. **生成失败**: 检查所有占位符是否都已转换为内容控制标签

### 验证步骤
1. 运行验证脚本查看检测到的标签
2. 确保所有必需的标签都存在
3. 测试生成功能

---

**完成以上步骤后，您的维修报价单就可以完全自动化生成了！** 🎉