#import "/typ/templates/news.typ": link-news, news-template

#show: news-template.with(
  date: "2026-11-30",
  title: "Typst 文档翻译的编年史",
  lang: "zh",
  region: "CN",
  tags: ("docs",),
  description: "官方文档及 zh、ja、es-AR、ru 社区翻译的时间线。",
)

#import "./docs-translations-chronicle.en.typ": figure-original-works-covers, figure-translations, lang-tag

英语是当今世界的通用语言，但会说英语的非母语者比英语母语者还多，因此按自己母语阅读技术文档的需求始终存在。对于Typst来说，文档本地化又更加重要，因为#link("https://www.w3.org/International/typography/gap-analysis/language-matrix.html")[不同语言文字有不同的字体排印规范]，而官方英文文档无法照顾到所有语言文字。

然而Typst目前仍在#link("https://0ver.org/")[v0]，许多功能仍在变化，所以其文档并不适合大规模翻译或本地化。尽管如此，各种语言的社区文档依然前赴后继地涌现出来：

- 原创文档：

  - #link("https://typst-doc-cn.github.io/tutorial/")[小蓝书 The Raindrop-Blue Book] (#lang-tag("zh"), 2024--2026, PDF + 网站, Apache-2.0)
  - #link("https://github.com/ToniGL68/ayuda-typst")[Manual de Typst en español - Primeros pasos] (#lang-tag("es-EU"), 2025, PDF)
  - #link("https://github.com/CRStefano/Typst-Handbook-A-Comprehensive-Guide")[Typst: From Zero to Hero] (#lang-tag("it-IT") + #lang-tag("en-GB"), 2026, PDF, CC0-1.0)
  - ……

  #figure-original-works-covers

- 官方文档的翻译：

  （下图大部分文字与圆点带有链接，单击可跳转至详情。）

  #figure-translations(lang: "zh")

其中官方文档的翻译又可按照构建方式分成三类：

- *另建式*（上图中与Typst*无连接*的时间线）

  这种方式直接用Typst、MS Word等创建PDF文件，最简单；但与上游Typst仓库没有任何关联，很难同步上游更新。翻译初期常常采用这种方式。

  采用这种方式的翻译：
  - zh: 2023年 Typst v0.1 时期Zuttergutao（又名CASEA）与Mathlab等创建的#link("https://github.com/Zuttergutao/Typstdocs-Zh-CN-")[最早那版中文翻译]，以及2026年既有中文文档过时后中央民族大学阿拉丁发到#link("https://typst-doc-cn.github.io/guide/#用户社区:~:text=QQ：主群 793548390")[中文社区QQ群]的那版翻译

- *fork式*（上图中与Typst有*实线连接*的时间线）

  这种方式fork上游Typst仓库以翻译相关文段，并用`git merge`同步上游更新。由于从Typst仓库生成文档需要编译复杂的Rust程序，这种方式门槛较高；不过它引入了Typst仓库的完整历史，所以同步更加稳定可靠。尽管如此，同步上游更新仍然需要#link("https://github.com/typst-jp/docs/blob/main/.github/workflows/merge-upstream.yml")[一系列技术性操作]，因为Typst仓库中与翻译无关的内容也可能出现合并冲突。

  采用这种方式的翻译：
  - zh: #link("https://typst-doc-cn.github.io/docs/")[中文社区在 Typst v0.10 时期的翻译]
  - #lang-tag("ja"): #link("https://typst-jp.github.io/docs/")[日文社区的翻译]
  - #lang-tag("es-AR"): #link("https://jassielof.github.io/typst/")[Jassiel的拉普拉塔河西班牙语翻译]

- *混接式*（上图中与Typst有*点线连接*的时间线）

  这种方式也导入上游Typst仓库的内容，但并不采用fork，而用某种更适合翻译的方法。具体方法因项目而异，一般来说会先从Typst仓库提取需要翻译的文段，导出成专门文件（格式可能是TOML表格、Typst字典等，内容是从文段位置到文段内容的映射），加以翻译，然后再导入回去生成文档。同步上游更新时，这种方式只需处理导出文件中的冲突，不必处理与翻译无关的冲突，所以比fork式翻译更方便。

  然而很讽刺，尚无任何混接式翻译成功跨越Typst版本更新过。这是因为导出格式需要自行设计，而目前还没有哪种格式活过一个Typst版本。

  采用这种方式的翻译：
  - zh: 中文社区#link("https://github.com/typst-doc-cn/docs")[在 Typst v0.13 时期的翻译（typst-docs-l10n）]与#link("https://typst-doc-cn.github.io/docs-8138/")[在 Typst v0.15 时期的翻译（docs-8138）]
  - #lang-tag("ru"): #link("https://typst-gost.ru/docs/typst")[Typst Gost最近新建的俄文翻译]

其中fork式翻译当前最主流，下面逐年介绍其历史。

= fork式翻译的编年史
（以下Typst版本发布日期按官方日志，其余日期按UTC+8）

== 2023年：Typst公开发布版本；中文社区启动翻译

+ 🔵#link("https://typst.app/docs/changelog/0.1.0/")[Typst v0.1.0]于2023-04-04发布，此前数月还有多个#link("https://typst.app/docs/changelog/earlier/")[早期版本]。

+ 🔵#link("https://typst.app/docs/changelog/0.5.0/")[Typst v0.5.0]于2023-06-09发布。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/8506922a826a61626721982d1c3eb70f2e7a9fb3")[2023-06-24 `8506922`]：克隆Typst官方仓库，修改typst-docs模块，从官方文档逆向工程制作模板与静态资源，创建「Typst中文文档」。

+ 🔵#link("https://typst.app/docs/changelog/0.6.0/")[Typst v0.6.0]于2023-06-30发布。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/6128ccb2a95fc1b98c50e9859a707e57d8ecbf8d")[2023-07-01 `6128ccb`]：合并上游，更新到Typst v0.6.0。

+ 🔵#link("https://typst.app/docs/changelog/0.7.0/")[Typst v0.7.0]于2023-08-07发布，#link("https://typst.app/docs/changelog/0.8.0/")[Typst v0.8.0]于2023-09-13发布。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/27b786d157889a53ecb7e110610ddca168ebb50a")[2023-09-17 `27b786d`]：跳过Typst v0.7.0，「直接在0.8的基础上改写」，从而更新到Typst v0.8.0。

+ 🔵#link("https://typst.app/docs/changelog/0.9.0/")[Typst v0.9.0]于2023-10-31发布，#link("https://typst.app/docs/changelog/0.10.0/")[Typst v0.10.0]于2023-12-04发布。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/002ac835ab2166e201916bf64df803d8eb21393e")[2023-12-05 `002ac83`]：最后一次在`0.8.0`分支更新。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/719ab4b9a62360afb453cc3f5127ebfc511102a9")[2023-12-08 `719ab4b`]：另建分支，更新到Typst v0.10.0。

== 2024年：中文翻译引发域外关注，但内容逐渐过时；日文社区启动翻译，最初克隆中文社区仓库，后来积极同步新版Typst

+ 🔵Typst官方人员于#link("https://github.com/typst/typst/pull/3425#issuecomment-1954341630")[2024-02-20讨论\#3425]时，表示中文翻译的情况欠佳，尽管确实有用且已注明非官方，但完全复刻官方文档当时专有的网站设计与源码还是“not great”。

+ 🔵Typst上游合并#link("https://github.com/typst/typst/commit/7ed257a3c7d9aa69e9f127e78a918b862c4d4f74")[2024-02-27 `7ed257a` (\#3429)]：美国人Jacob Hummer向typst-docs模块添加能生成JSON的CLI，JSON中包含文档各部分的HTML，可用于构建网站；不过Typst官方内部构建时并不使用。

+ 🔵#link("https://typst.app/docs/changelog/0.11.0/")[Typst v0.11.0]于2024-03-15发布，#link("https://typst.app/docs/changelog/0.11.1/")[Typst v0.11.1]于2024-05-17发布。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/e84c3e40cee6b44c96c1f571366df74913aa860c")[2024-06-11 `e84c3e4`]：克隆中文社区仓库，创建「Typstドキュメント」（Typst文档）；后来明确为「Typstドキュメント日本語版」。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/deb3c25fbed41969af3a6dd6db89b51e2cf11998")[2024-08-19 `deb3c25` (\#40)]：合并上游，更新到Typst v0.11.0。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/b9e4d1aaf7b88461a156cb0cc975ba117c2aaa9d")[2024-08-25 `b9e4d1a` (\#47)]：合并上游，更新到Typst v0.11.1。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/issues/54")[2024-08-26创建\#54]，注意到Typst官方在#link("https://github.com/typst/typst/pull/3425#issuecomment-1954341630")[\#3425]对网站设计与源码的意见，准备另外开发网站生成器，避免著作权争议。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/509040efe27b40a81ee0136ff59b71b4bad92986")[2024-10-08 `509040e`]：提示「本教程存在过时问题，更详细教程请阅读#link("https://typst-doc-cn.github.io/tutorial/")[小蓝书]和#link("https://typst-doc-cn.github.io/guide/")[Typst中文社区导航FAQ]」。

+ 🔵#link("https://typst.app/docs/changelog/0.12.0/")[Typst v0.12.0]于2024-10-18发布。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/69f9d4179b947891bcd2a7490d7677f91543c5c6")[2024-10-23 `69f9d41` (\#62)]：合并上游，更新到Typst v0.12.0。

== 2025年：中文翻译基本停滞，中文社区重心移至其它站点；日文翻译再接再厉，内容与样式一同发展

+ 🔵#link("https://typst.app/docs/changelog/0.13.0/")[Typst v0.13.0]于2025-02-19发布。

+ 🐼中文社区 #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/6eb732587f4faf35291973cac798ef52ff81565d")[2025-03-02 `6eb7325`]：该仓库最后一次更新，删除《中文用户指南》中已迁移到#link("https://typst-doc-cn.github.io/guide/")[中文社区导航]的内容。

+ 🔵#link("https://typst.app/docs/changelog/0.13.1/")[Typst v0.13.1]于2025-03-07发布。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/027451a05cb2d99f45411a28d3939d629114f9e6")[2025-03-29 `027451a` (\#109)]：合并上游，更新到Typst v0.13.0。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/5c056b7f890784c3bf0677f85d33673d244b0e0a")[2025-04-01 `5c056b7` (\#111)]：合并上游，更新到Typst v0.13.1。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/c5148769cf3d2a12dd7ff9d240a44d7b925f37f9")[2025-04-12 `c514876` (\#117)]：针对先前创建的#link("https://github.com/typst-jp/docs/issues/54")[\#54]，用Hono JSX开发网站生成器，替代先前官方文档逆向工程结果。

+ 🗻日文社区 #link("https://github.com/typst-community/typst-docs-web/commit/7618dd58a6900085ec0f268ef7a393f303a278a8")[2025-09-21 `7618dd5`]：将网站生成器导出为可复用的typst-docs-web仓库。

+ 🔵#link("https://typst.app/docs/changelog/0.14.0/")[Typst v0.14.0]于2025-10-24发布，#link("https://typst.app/docs/changelog/0.14.1/")[Typst v0.14.1]于2025-12-03发布，#link("https://typst.app/docs/changelog/0.14.2/")[Typst v0.14.2]于2025-12-12发布。

+ 🔵Typst官方人员于#link("https://github.com/typst-community/typst-docs-web/discussions/38")[2025-11-07]向社区表示正在将文档构建流程迁移到Typst，估计之后不再支持JSON。

== 2026年：日文翻译稳步进行，但Typst版本略微落后；Typst官方迁移文档构建流程至Typst，西语翻译随之启动

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/741ce18762a16b1c1e0cfc927107bde12d680abe")[2026-02-15 `741ce18` (\#340)]：合并上游，更新到Typst v0.14.0。

+ 🔵Typst官方#link("https://github.com/typst/typst/commit/c190c21639312242ed634ea3192077e22bff484a")[2026-05-06 `c190c21` (\#8138)]：迁移文档构建流程至Typst，同时不再支持JSON。

+ 🔵#link("https://typst.app/docs/changelog/0.15.0/")[Typst v0.15.0]于2026-06-15发布，#link("https://typst.app/docs/changelog/0.15.1/")[Typst v0.15.1]于2026-07-17发布。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/0395a2046252b9ad431a9471a864fede4b8500bb")[2026-09-06 `0395a20` (\#415)]：合并上游，更新到Typst v0.14.1。

+ 🧉Jassiel #link("https://github.com/typst/typst/commit/796b0804acc79df959bf363138e32cbae95003c9")[2026-09-30 `796b080`]：以Typst构建流程为基础，创建 Documentación de Typst en español rioplatense（拉普拉塔河西班牙语Typst文档）。

+ 🗻日文社区 #link("https://github.com/typst-jp/docs/commit/3cab60eb3b76db0472258fe8e24ef92e249ae440")[2026-10-02 `3cab60e` (\#437)]：合并上游，更新到Typst v0.14.2。

= 碎碎念

日文社区翻译得最勤奋。请看他们仓库的#link("https://github.com/typst-jp/docs/pulls?q=is%3Apr")[三百多条 pull request]！随便点开一条「`/docs/…`の翻訳/再翻訳」，都有多人审核翻译，有时还会推敲好几轮。

中文社区虽然形成很早，但一直没有图标。大家#link("https://github.com/typst-doc-cn/guide/discussions/85")[曾经讨论过数次]，但至今没有结果。

另外，除了本文介绍的这种系统性文档，其实还有零散问答集合与只针对个别主题的文档，例如 #link("https://sitandr.github.io/typst-examples-book/book/")[Typst Examples Book]、中文社区导航站的#link("https://typst-doc-cn.github.io/guide/FAQ.html")[常见问题集合]、关于设置中文字体的#link("https://ydx-2147483647.github.io/typst-set-font/")[typst-set-font]。


---

_#link("https://forum.typst.app/u/y.d.x")[Y.D.X.] 后来将本页#link("https://forum.typst.app/t/a-chronicle-of-typst-documentation-translations/10330")[转发]到了论坛。_
