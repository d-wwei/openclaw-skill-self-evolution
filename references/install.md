# Self-Evolution Skill — OpenClaw 安装与发布

## 从 GitHub 安装

```bash
# 克隆到 OpenClaw 工作区
git clone https://github.com/YOUR_USERNAME/openclaw-skill-self-evolution.git skills/self-evolution

# 或复制到本地托管目录
git clone https://github.com/YOUR_USERNAME/openclaw-skill-self-evolution.git /tmp/self-evolution-skill
mkdir -p ~/.openclaw/skills
cp -r /tmp/self-evolution-skill ~/.openclaw/skills/self-evolution
```

## 配置（可选）

在 `~/.openclaw/openclaw.json` 中可为该 skill 单独配置：

```json5
{
  "skills": {
    "entries": {
      "self-evolution": {
        "enabled": true
      }
    }
  }
}
```

如需在沙箱中运行进化（执行 git、测试），需在沙箱环境中安装 git 并允许执行与写文件。

## 发布到 ClawHub

**1. 安装 ClawHub CLI**（若尚未安装）

```bash
npm install -g clawhub
# 或: pnpm add -g clawhub
```

若出现依赖错误（如 `stdin-discarder` 找不到），可到 [clawhub.ai](https://clawhub.ai) 查看当前推荐的安装方式。

**2. 登录**

```bash
clawhub login
```

按提示在浏览器中完成登录（需要 GitHub 等账号，且账号至少注册一周才能发布）。

**3. 发布**

在本仓库根目录执行：

```bash
./publish-to-clawhub.sh
```

或直接执行命令：

```bash
clawhub publish . --slug self-evolution --name "Self-Evolution" --version 1.0.0 --tags latest --changelog "Initial release: evolution cycle workflow from Ouroboros"
```

发布成功后，他人可通过 `clawhub install self-evolution` 安装。
