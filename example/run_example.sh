#!/bin/bash

# docx_template 示例项目运行脚本

echo "📦 docx_template 示例项目"
echo "=========================="
echo ""

# 检查Dart是否安装
if ! command -v dart &> /dev/null; then
    echo "❌ 错误: 未找到Dart SDK"
    echo "请先安装Dart SDK: https://dart.dev/get-dart"
    exit 1
fi

echo "✅ Dart SDK 已安装"

# 检查pubspec.yaml是否存在
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ 错误: 找不到 pubspec.yaml 文件"
    exit 1
fi

echo "✅ pubspec.yaml 文件存在"

# 获取依赖
echo ""
echo "📥 获取依赖包..."
dart pub get

if [ $? -ne 0 ]; then
    echo "❌ 错误: 依赖包获取失败"
    exit 1
fi

echo "✅ 依赖包获取成功"

# 检查模板文件
echo ""
if [ ! -f "template.docx" ]; then
    echo "⚠️  警告: 找不到 template.docx 文件"
    echo "请确保模板文件存在，或查看 TEMPLATE_INSTRUCTIONS.md 获取创建说明"
    echo ""
    read -p "是否继续运行示例? (y/n): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo "✅ 模板文件存在"
fi

# 运行示例
echo ""
echo "🚀 运行示例程序..."
echo ""

dart run main_enhanced.dart

echo ""
echo "🎯 示例运行完成!"