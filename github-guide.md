# GitHub 操作指南 + Claude Code 速查手册

---

## 一、GitHub 界面模块中英对照

### 1.1 顶部导航栏 (Top Navigation)

| 英文 | 中文 | 功能说明 |
|------|------|----------|
| **Search or jump to...** | 搜索或跳转 | 全局搜索仓库、代码、用户、Issue 等 |
| **Pull requests** | 拉取请求 | 查看你参与的所有 PR，包括创建的和审查的 |
| **Issues** | 问题 | 查看分配给你的或你创建的所有 Issue |
| **Codespaces** | 代码空间 | 基于云的开发环境，无需本地配置即可编码 |
| **Marketplace** | 应用市场 | 浏览和安装 GitHub App、Actions 等第三方工具 |
| **Explore** | 探索 | 发现热门仓库、话题、趋势项目 |
| **Notifications** | 通知 | 查看仓库活动提醒（PR、Issue、评论等） |
| **Profile** | 个人资料 | 查看和编辑你的 GitHub 个人主页 |

### 1.2 仓库主页模块 (Repository Home)

| 英文 | 中文 | 功能说明 |
|------|------|----------|
| **Code** | 代码 | 浏览源代码、文件目录、分支选择、克隆地址 |
| **Issues** | 问题追踪 | 记录 Bug、功能请求、任务等，可分配、打标签、关联 PR |
| **Pull requests** | 拉取请求 | 代码审查和合并的协作流程，团队成员在此讨论代码变更 |
| **Actions** | 动作/工作流 | CI/CD 自动化平台，可配置测试、构建、部署流水线 |
| **Projects** | 项目看板 | 类似 Trello/Jira 的任务看板，支持拖拽管理 Issue 和 PR |
| **Wiki** | 维基 | 为仓库编写文档页面，支持 Markdown |
| **Security** | 安全 | 查看依赖漏洞警报、安全策略、代码扫描结果 |
| **Insights** | 洞察 | 仓库数据分析：流量、贡献者、提交频率、依赖关系 |
| **Settings** | 设置 | 仓库配置：权限、分支保护、Secrets、Pages、Webhook 等 |

### 1.3 Code 标签页子模块

| 英文 | 中文 | 功能说明 |
|------|------|----------|
| **main / master** | 主分支 | 默认的主代码分支，下拉可切换其他分支 |
| **Branches** | 分支 | 查看所有分支，对比分支差异 |
| **Tags** | 标签 | 查看版本标签（如 v1.0.0），通常用于发布版本 |
| **Go to file** | 跳转到文件 | 快速搜索并打开仓库中的某个文件 |
| **Add file** | 添加文件 | 上传文件或直接新建文件到仓库 |
| **Code** (绿色按钮) | 代码按钮 | 获取 HTTPS/SSH 克隆地址，或下载 ZIP |
| **README** | 自述文件 | 仓库首页显示的说明文档，通常介绍项目用途和使用方法 |
| **LICENSE** | 许可证 | 开源协议文件，规定他人如何使用你的代码 |
| **.gitignore** | 忽略文件 | 指定 Git 不需要跟踪的文件和目录 |

### 1.4 Pull Request 页面模块

| 英文 | 中文 | 功能说明 |
|------|------|----------|
| **Conversation** | 讨论 | PR 的评论交流区域，可讨论代码变更 |
| **Commits** | 提交记录 | 查看该 PR 包含的所有 commit |
| **Checks** | 检查 | 显示 CI/CD 自动化检查（测试、构建等）的结果 |
| **Files changed** | 文件变更 | 查看本次 PR 修改了哪些文件，逐行对比差异（diff） |
| **Review changes** | 审查变更 | 对代码进行批准（Approve）、请求修改（Request changes）或仅评论 |
| **Merge pull request** | 合并拉取请求 | 将分支代码合并到目标分支 |
| **Squash and merge** | 压缩合并 | 将多个 commit 合并为一个后合并 |
| **Rebase and merge** | 变基合并 | 将分支变基到目标分支后合并，保持线性历史 |
| **Close** | 关闭 | 不合并，直接关闭 PR |
| **Draft** | 草稿 | PR 的草稿状态，表示还未准备好审查 |

### 1.5 Issues 页面模块

| 英文 | 中文 | 功能说明 |
|------|------|----------|
| **Open** | 开启中 | 尚未关闭的 Issue |
| **Closed** | 已关闭 | 已解决的 Issue |
| **Labels** | 标签 | 给 Issue 分类（如 bug、enhancement、help wanted） |
| **Milestones** | 里程碑 | 按版本或时间节点分组管理 Issue 和 PR |
| **Assignees** | 被指派人 | 指定处理该 Issue 的负责人 |
| **Linked pull requests** | 关联的 PR | 与该 Issue 相关联的 Pull Request |
| **Lock conversation** | 锁定讨论 | 禁止非协作者继续评论 |
| **Pin issue** | 置顶 Issue | 将重要 Issue 固定在列表顶部 |
| **Transfer issue** | 转移 Issue | 将 Issue 转移到其他仓库 |

### 1.6 Settings 设置模块

| 英文 | 中文 | 功能说明 |
|------|------|----------|
| **General** | 常规 | 仓库名称、描述、可见性、默认分支、社交预览图 |
| **Access** | 访问权限 | 协作者管理、团队权限、部署密钥 |
| **Code and automation** | 代码与自动化 | 分支保护规则、标签、Actions 权限、Webhook |
| **Security** | 安全 | 依赖项审查、代码扫描、密钥扫描 |
| **Pages** | 页面 | GitHub Pages 静态网站托管配置 |
| **Integrations** | 集成 | GitHub Apps、安装的应用程序 |
| **Secrets and variables** | 密钥与变量 | 存储敏感信息（如 API Key），在 Actions 中使用 |
| **Notifications** | 通知设置 | 配置该仓库的邮件/网页通知方式 |

---

## 二、GitHub 常用操作速查

### 2.1 仓库操作

```bash
# 克隆仓库到本地
git clone https://github.com/用户名/仓库名.git

# 查看远程地址
git remote -v

# 添加远程仓库
git remote add origin https://github.com/用户名/仓库名.git

# 修改远程地址
git remote set-url origin https://github.com/用户名/仓库名.git
```

### 2.2 分支操作

```bash
# 查看分支
git branch              # 本地分支
git branch -r           # 远程分支
git branch -a           # 所有分支

# 创建并切换分支
git checkout -b 新分支名       # 旧方式
git switch -c 新分支名         # 新方式（推荐）

# 切换分支
git checkout 分支名
git switch 分支名

# 合并分支
git checkout main
git merge 功能分支名

# 删除分支
git branch -d 分支名          # 已合并的分支
git branch -D 分支名          # 强制删除

# 推送本地分支到远程
git push -u origin 分支名

# 拉取远程分支
git pull origin 分支名
```

### 2.3 提交代码

```bash
# 查看文件状态
git status

# 添加文件到暂存区
git add 文件名                # 添加单个文件
git add .                     # 添加所有变更
git add -p                    # 交互式选择代码块

# 提交变更
git commit -m "提交信息"
git commit -m "标题" -m "详细描述"

# 修改上一次提交
git commit --amend

# 推送到远程
git push
git push origin 分支名
```

### 2.4 同步与更新

```bash
# 拉取远程更新（自动合并）
git pull

# 获取远程更新（不自动合并）
git fetch

# 变基同步
git pull --rebase

# 查看远程分支最新状态
git fetch --all
```

### 2.5 撤销操作

```bash
# 撤销工作区的修改（未 add）
git checkout -- 文件名
git restore 文件名

# 撤销暂存区的修改（已 add 未 commit）
git reset HEAD 文件名
git restore --staged 文件名

# 回退到指定版本
git reset --hard HEAD~1       # 回退1个版本
git reset --hard 提交哈希     # 回退到指定 commit

# 查看操作历史（用于恢复）
git reflog
```

### 2.6 查看与对比

```bash
# 查看提交历史
git log
git log --oneline             # 简洁模式
git log --graph --oneline     # 图形化分支历史

# 查看某次提交的详情
git show 提交哈希

# 查看工作区与暂存区的差异
git diff

# 查看暂存区与最新提交的差异
git diff --cached

# 查看指定文件的修改历史
git blame 文件名
```

---

## 三、Claude Code 常用命令

### 3.1 基础交互

| 命令 | 功能 |
|------|------|
| `/help` | 显示所有可用命令的帮助信息 |
| `/clear` | 清空当前对话上下文 |
| `/compact` | 压缩对话历史，保留关键信息以节省上下文空间 |
| `/cost` | 显示当前对话的 token 消耗和预估费用 |
| `/undo` | 撤销上一次的文件修改 |
| `/review` | 审查当前分支的代码变更 |
| `/commit` | 自动分析变更并生成提交信息，执行 git commit |

### 3.2 文件操作

| 命令 | 功能 |
|------|------|
| `/edit` | 进入编辑模式，对文件进行精确修改 |
| `/add` | 添加文件到 git 暂存区 |
| `/git` | 执行任意 git 命令 |
| `/ls` | 列出目录内容 |
| `/cat` | 查看文件内容 |

### 3.3 调试与测试

| 命令 | 功能 |
|------|------|
| `/test` | 运行测试套件（需配置） |
| `/debug` | 进入调试模式，分析错误 |
| `/lint` | 运行代码检查工具 |

### 3.4 快捷输入方式

除了斜杠命令，你也可以直接自然语言描述需求：

```
"帮我写一个 Python 脚本处理 CSV 文件"
"修复这个函数的 bug"
"把这段代码重构得更清晰"
"解释一下这个正则表达式"
```

### 3.5 常用技巧

| 技巧 | 说明 |
|------|------|
| `>` 多行输入 | 输入 `>` 后按回车可输入多行内容 |
| `@文件名` | 在对话中引用某个文件，Claude 会自动读取 |
| `@函数名` | 引用代码中的特定函数或类 |
| `#issue编号` | 引用 GitHub Issue（在相关仓库中） |
| `!命令` | 在对话中直接执行 shell 命令 |
| `/` 触发补全 | 输入 `/` 查看所有可用命令 |

---

## 四、GitHub Flow 协作流程

```
1. 从 main 分支创建功能分支
   git checkout -b feature/新功能

2. 编写代码并提交
   git add .
   git commit -m "添加新功能"

3. 推送到远程
   git push -u origin feature/新功能

4. 在 GitHub 上创建 Pull Request

5. 代码审查（Code Review）

6. 合并到 main 分支（Merge）

7. 删除已合并的功能分支
```

---

## 五、术语表

| 英文术语 | 中文翻译 | 含义 |
|----------|----------|------|
| Repository (Repo) | 仓库 | 代码的存储空间，包含所有文件和版本历史 |
| Fork | 分叉/复刻 | 复制别人的仓库到自己的账号下，用于独立开发 |
| Clone | 克隆 | 将远程仓库下载到本地 |
| Commit | 提交 | 保存代码变更的快照，附带说明信息 |
| Branch | 分支 | 代码的平行线，用于独立开发不同功能 |
| Merge | 合并 | 将一个分支的代码合并到另一个分支 |
| Pull Request (PR) | 拉取请求 | 请求合并代码，是代码审查的载体 |
| Issue | 问题/议题 | 追踪 Bug、功能请求、讨论等 |
| Release | 发布 | 标记一个稳定版本，通常附带更新说明 |
| Tag | 标签 | 给某个 commit 打标记，常用于版本号 |
| Diff | 差异 | 显示两个版本之间的代码变化 |
| Staging Area | 暂存区 | commit 前的准备区域，可精确选择要提交的改动 |
| HEAD | 头指针 | 当前所在分支的最新 commit |
| Remote | 远程 | 托管在服务器上的仓库副本（如 GitHub） |
| Origin | 起源 | 默认的远程仓库名称 |
| Upstream | 上游 | 你 Fork 的原始仓库 |
| Fetch | 获取 | 从远程下载最新变更，但不合并 |
| Push | 推送 | 将本地 commit 上传到远程仓库 |
| Pull | 拉取 | 从远程获取变更并合并到本地 |
| Rebase | 变基 | 将 commit 序列移到另一个基准点上 |
| Cherry-pick | 遴选 | 选取某个 commit 应用到当前分支 |
| Blame | 追溯 | 查看每行代码最后是谁修改的 |
| .gitignore | 忽略规则 | 告诉 Git 哪些文件不需要跟踪 |
| README | 自述文件 | 项目说明文档 |
| LICENSE | 许可证 | 开源协议 |
| CI/CD | 持续集成/持续部署 | 自动化测试和部署流程 |
| Webhook | 网络钩子 | 仓库事件触发的外部通知机制 |
| Gist | 代码片段 | 分享小段代码的轻量服务 |
