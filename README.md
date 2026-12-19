# 蒋峰个人主页维护手册

[中文首页](https://fjiangai.github.io/zh/) · [英文首页](https://fjiangai.github.io/) · [论文](https://fjiangai.github.io/zh/publications/) · [简历](https://fjiangai.github.io/zh/cv/) · [PDF 生成记录](https://github.com/fjiangAI/fjiangAI.github.io/actions/workflows/cv.yml)

日常更新从 [`_data/`](_data/) 开始。网页使用 Jekyll 读取数据。修改一篇论文只需编辑一条记录，首页、论文页和网页版简历会按展示规则引用它。

## 第一次修改

1. 从下表打开文件。点击铅笔图标，复制一条相似记录，在副本里改文字。想改多个文件，可以在仓库首页按 `.` 进入网页编辑器。
2. 保留每行开头的空格，检查 `zh` 和 `en` 两份文字。系统不会自动翻译。论文标题、作者和链接中英文共用。
3. 选择 **Commit changes**，建议新建分支并打开 Pull Request。检查 **Files changed**，确认没有误改其他条目。
4. 等 **Build CV** 通过，在 Actions 对应运行的 **Artifacts → English-CV** 下载预览。合并到 `master` 后，网页和 PDF 将自动更新。若直接提交到 `master`，会直接进入发布流程。

## 修改哪一个文件

| 要改的内容 | 文件 | 同步范围 |
| --- | --- | --- |
| 姓名、职称、导师身份、院校、头像文件名、邮箱、学术主页和个人简介 | [profile.yml](_data/profile.yml) | 首页、简历、导航、搜索摘要及旧文章侧栏按需引用 |
| 招生文案、邮件主题、按钮 | [recruitment.yml](_data/recruitment.yml) | 首页“加入我们” |
| 论文、署名、代码、代表作 | [papers.yml](_data/papers.yml) | 论文页全部显示，代表作另见首页及简历 |
| 新闻、录用和获奖消息 | [updates.yml](_data/updates.yml) | 首页前四条直接显示，其他收入“往期动态” |
| 研究方向和项目链接 | [topics.yml](_data/topics.yml) | 首页研究方向 |
| 学生资源、指南、博客 | [resources.yml](_data/resources.yml) | 首页学生资源 |
| 工作、教育、主持项目 | [experience.yml](_data/experience.yml) · [education.yml](_data/education.yml) · [grants.yml](_data/grants.yml) | 简历 |
| 专委会职务、会议服务 | [services.yml](_data/services.yml) | `committees` 同时出现在首页和简历，`reviewing` 只在简历显示 |
| 荣誉竞赛、教学 | [awards.yml](_data/awards.yml) · [teaching.yml](_data/teaching.yml) | 简历 |
| 页面标题、导航、栏目名、作者符号说明 | [labels.yml](_data/labels.yml) | 六个中英文页面，两个语言区要保留相同的键 |

### 新增论文或修改通讯作者

在 [papers.yml](_data/papers.yml) 搜索标题关键词即可改已有记录。新增时，在对应年份的最前面插入一条，年份从新到旧排列。以下数据仅作示例。

```yaml
- year: 2027
  venue: "ACL"
  title: "Example: A Dialogue Study"
  authors: "First Author#, Second Author#, Feng Jiang*, Last Author*"
  url: "https://example.org/paper"
  code: "https://github.com/example/project"
  accepted: true
  featured: true
```

- `year`、`venue`、`title` 和 `authors` 必填。年份用不带引号的整数。没有公开链接时，删除 `url` 或 `code` 对应行。
- 在作者名后直接加 `*` 表示通讯作者，`#` 表示共同第一作者。多人共享角色时各自标注。姓名与个人资料一致时会自动加粗，不用写 HTML。
- 已录用但未正式出版可写 `accepted: true`，出版后删除这行。保留 `featured: true` 才会列入首页、网页版简历及英文 PDF 的代表作。布尔值不要加引号。
- 新增论文不会自动生成新闻。需要在首页发布录用消息时，再编辑 [updates.yml](_data/updates.yml)。
- 历史目录 `_publications/` 仅保留旧文章详情链接。日常新增论文无需创建单独的 Markdown 文件。

### 新增动态

将以下格式插到 [updates.yml](_data/updates.yml) 第一条记录前。月份使用两位数字。每条动态写成一个段落，可用 Markdown 加粗和链接。

```yaml
- month: "2027-04"
  zh: "示例论文 [Example](https://example.org/paper) 获 **ACL 2027** 录用。"
  en: "Our paper [Example](https://example.org/paper) was accepted at **ACL 2027**."
```

### 修改任职、招生和个人资料

- 在 [profile.yml](_data/profile.yml) 改 `position` 和 `supervisor`。简历里标有 `current: true` 的工作经历自动取当前职称和单位。若是新任职，先把旧记录改成带 `role`、`zh` 和 `en` 的历史记录并补上结束时间，再新建一条当前记录。
- `intro` 是首屏简介，`background` 是学术经历，`research_summary` 是搜索摘要中的研究概述。个人叙述里的历史事实需单独更新。学术经历和学术服务支持 `[文字](网址)`。
- 招生每个段落对应 [recruitment.yml](_data/recruitment.yml) 的一个列表项。收信地址取自个人资料的 `email`。修改 `subject` 时直接填写主题文字即可。
- 换头像时将照片上传至 [images/](images/)，再设置 `avatar` 为文件名，例如 `feng-jiang.jpg`。更换同名图片则无需改数据。头像为圆形取景，建议用与现有照片构图接近的竖版肖像。
- 研究方向的 `projects` 按“项目名和网址”成对填写，保留 `icon` 中的图形路径。学生资源用 `url`、`zh`、`en` 各一行。
- 工作、教育和项目经历按文件顺序显示。`date.zh` 和 `date.en` 是可直接修改的日期文字，默认把最近的经历放在最前。

### YAML 常见错误

使用半角冒号加空格，缩进用两个空格，不要用 Tab。标题或正文中有 `:`、`#`、`*` 等符号时，建议给整段文字加英文双引号。文中有英文双引号时写成 `\"`，也可以用中文引号。避免复制出相同的字段名。

## 英文 PDF 如何更新

[Build CV](.github/workflows/cv.yml) 先校验数据，再构建整个站点。Chrome 按英文 [CV 页面](https://fjiangai.github.io/cv/) 的打印样式生成 A4 文件。中文页面的下载按钮也指向这份英文简历。篇幅会随内容增长，新增代表作后建议检查分页。

- **PR 阶段**只生成预览，不回写仓库。预览保留 14 天。
- **合并后**，工作流重新生成简历。检测到变化时，机器人只提交 [assets/Curriculum_Vitae.pdf](assets/Curriculum_Vitae.pdf)，并请求 GitHub Pages 重新构建。仅改 README 或 PDF 不会再次触发推送构建。
- **手动重跑**可打开 [Actions → Build CV](https://github.com/fjiangAI/fjiangAI.github.io/actions/workflows/cv.yml)，选择 **Run workflow** 和 `master`。在其他分支手动运行只生成预览。
- **失败时**展开红色步骤。`Check bilingual data` 失败时根据文件名和条目号修正数据。`publish` 失败时检查仓库是否允许 Actions 写入内容、请求 Pages 构建，以及分支规则是否允许机器人提交。无需在数据文件中保存密码或令牌。如果分支规则要求审阅所有提交，可以下载生成的 PDF，按原路径用 PR 更新。

## 可选的本地检查

在仓库根目录运行。使用 Ruby 3.2 或更高版本、Bundler、Node.js 22、Chrome 和中文字体。Windows 上可用 `CHROME_PATH` 指定 Chrome 或 Edge 的可执行文件。下面的命令会在本地生成预览，不覆盖仓库的 PDF。

```sh
bundle install
ruby _scripts/check-data.rb
bundle exec jekyll build
npm install --prefix _scripts --no-save --package-lock=false --ignore-scripts playwright-core@1.62.1
node _scripts/render-cv.cjs _site _site/preview.pdf
```

日常维护无需修改 `_includes/`、`_layouts/`、`_pages/` 或 `assets/css/`。站点部署域名等技术设置保留在 `_config.yml`。旧主题的 `authors.yml`、`navigation.yml` 和 `ui-text.yml` 不负责新版主页的个人资料。

## 模板来源

本站基于 [AcademicPages](https://academicpages.github.io/) 和 [Minimal Mistakes](https://github.com/mmistakes/minimal-mistakes)。原模板由 Stuart Geiger 改编，Minimal Mistakes © 2016 Michael Rose，遵循 [MIT 许可](LICENSE)。
