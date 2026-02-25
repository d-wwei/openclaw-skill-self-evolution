# 发布到 GitHub

本仓库已在本地完成 git 初始化和首次提交。按下面任选一种方式推到 GitHub 即可。

## 方式一：用 GitHub CLI（推荐）

已安装 [gh](https://cli.github.com/) 时，在本目录执行：

```bash
cd /path/to/ouroboros/openclaw-skill-self-evolution
gh repo create openclaw-skill-self-evolution --public --source=. --remote=origin --push
```

（若 GitHub 上已有同名仓库，可改用其他名字，例如 `self-evolution-openclaw-skill`。）

## 方式二：在 GitHub 网页新建仓库再推送

1. 打开 https://github.com/new
2. Repository name 填：`openclaw-skill-self-evolution`（或你喜欢的名字）
3. 选 Public，**不要**勾选 “Add a README” 等（本地已有）
4. 创建后，在本目录执行（把 `YOUR_USERNAME` 换成你的 GitHub 用户名）：

```bash
cd /path/to/ouroboros/openclaw-skill-self-evolution
git remote add origin https://github.com/YOUR_USERNAME/openclaw-skill-self-evolution.git
git branch -M main
git push -u origin main
```

推送完成后，把 README 里的 `YOUR_USERNAME` 替换成你的 GitHub 用户名，再 commit 并 push 一次即可。
