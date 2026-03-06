# Contributing to OpenClaw Safety Kit

感谢你的贡献！以下是参与指南。

## 如何贡献

### 报告问题

1. 检查是否已有类似Issue
2. 创建新Issue，包含：
   - 问题描述
   - 复现步骤
   - 环境信息（OS, OpenClaw版本）
   - 错误日志

### 提交代码

1. Fork 本仓库
2. 创建特性分支：`git checkout -b feature/amazing-feature`
3. 提交更改：`git commit -m 'Add amazing feature'`
4. 推送分支：`git push origin feature/amazing-feature`
5. 创建 Pull Request

### 代码规范

- 使用bash编写脚本
- 添加清晰的注释
- 包含错误处理
- 测试通过后再提交

### 测试

```bash
# 运行所有测试
./tests/run_all.sh

# 测试特定脚本
./tests/test_backup.sh
```

## 开发指南

### 本地开发

```bash
git clone https://github.com/kami/openclaw-safety-kit.git
cd openclaw-safety-kit

# 创建软链接到OpenClaw目录进行测试
ln -s $(pwd)/scripts ~/.openclaw/workspace/scripts-safety-test
```

### 添加新工具

1. 在 `scripts/` 下创建脚本
2. 添加执行权限：`chmod +x script.sh`
3. 更新 README.md
4. 添加测试用例

## 安全准则

- 不要提交API Key或个人敏感信息
- 使用占位符代替真实数据
- 所有脚本必须经过脱敏处理

## 联系方式

- Issue: GitHub Issues
- Discussion: GitHub Discussions

再次感谢你的贡献！
