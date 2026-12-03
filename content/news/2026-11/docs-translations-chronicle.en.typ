#import "/typ/templates/news.typ": link-news, news-template

#let lang-tag(tag) = link("https://r12a.github.io/app-subtags/index?check=" + tag, tag)

#let figure-original-works-covers = {
  show figure: it => html.figure(
    // Make the figure body horizontally scrollable on narrow screens
    style: "margin-inline: auto; max-width: 100%; overflow-x: auto;",
    html.frame(it.body),
  )
  figure(grid(
    columns: 3,
    gutter: 1em,
    ..range(3).map(p => {
      // The first two pages assume a white background, and the second page also requires a border
      show: block.with(fill: white, stroke: if p == 1 { gray + 0.5pt })
      // Link to the sources (see also NOTICE.md)
      show: link.with(
        (
          // 小蓝书's URL is a floating link to the latest PDF. The only versioned PDF as of writing is severely outdated (published on 2024-02-29)
          "https://nightly.link/typst-doc-cn/tutorial/workflows/build/main/ebook.zip",
          "https://github.com/ToniGL68/ayuda-typst/blob/81d561a4cc3f4c4014e65c195e7fa77d9564fcf9/manual-espa%C3%B1ol-typst.pdf",
          "https://github.com/CRStefano/Typst-Handbook-A-Comprehensive-Guide/blob/09f1ac8b0723c1c2b7635225725d968610031432/TYPST%20HANDBOOK_FROM%20ZERO%20TO%20HERO_STEFANO%20COELATI%20RAMA_IT.pdf",
        ).at(p),
      )
      image("/assets/2026-11-original-works-covers.pdf", page: p + 1, height: 12em)
    })
  ))
}

#let today = "2026-11-30"

#let build-diagram(lang: "en") = {
  // All dates are in UTC+8, although that should not really matter for our use case.

  let parse-date(date) = {
    let (y, m, d) = date.split("-").map(int)
    datetime(year: y, month: m, day: d)
  }
  assert.eq(parse-date("2026-11-30"), datetime(year: 2026, month: 11, day: 30))

  let babel(en: [], zh: []) = if lang == "zh" { zh } else { en }

  show: block.with(fill: white, inset: (y: 2em))

  set smallcaps(all: true)
  show regex(`[（(]#\d+[)）]`.text): set text(0.8em)
  set text(lang: lang, font: babel(
    en: ("Libertinus Serif", "Source Han Serif SC"),
    zh: "Source Han Serif SC",
  ))

  align(center, title(babel(
    en: [Timeline of Typst Documentation\ and Community Translations],
    zh: [Typst文档及社区翻译的时间线],
  )))

  let typst-tag = (
    // Reference: `gh release --repo typst/typst list --json 'tagName,publishedAt' --exclude-pre-releases`
    "v0.1.0": "2023-04-05",
    "v0.5.0": "2023-06-09",
    "v0.6.0": "2023-06-30",
    "v0.7.0": "2023-08-08",
    "v0.8.0": "2023-09-13",
    "v0.9.0": "2023-10-31",
    "v0.10.0": "2023-12-04",
    "v0.11.0": "2024-03-16",
    "v0.11.1": "2024-05-17",
    "v0.12.0": "2024-10-19",
    "v0.13.0": "2025-02-20",
    "v0.13.1": "2025-03-07",
    "v0.14.0": "2025-10-24",
    "v0.14.1": "2025-12-04",
    "v0.14.2": "2025-12-13",
    "v0.15.0": "2026-06-16",
    "v0.15.1": "2026-07-17",
  )

  let palette = (
    typst: eastern, // brand color
    zh: rgb("f06292"), // var(--vp-c-brand-1) in typst-doc-cn/guide
    ja: oklch(62.7%, 0.194, 149.214deg), // .text-green-600 in typst-docs-web <TranslationStatusAlert>
    es-AR: rgb("f6b40e"), // ñ in favicon.typ in jassielof/typst
    ru: rgb("2563e8"), // light color in logo.svg in typst-gost/website
  )

  let timelines = (
    typst: (
      fill: palette.typst,
      x: 5em,
      body-side: left,
      icon: {
        show: place.with(dx: 0.5em, dy: -2.5em)
        show: link.with("https://typst.app/home")
        image(bytes(read("/assets/typst.svg").replace("currentColor", palette.typst.to-hex())), height: 3em)
      },
      events: {
        let dy = (
          "v0.13.0": -0.1em,
          "v0.13.1": 0.1em,
          "v0.14.1": -0.2em,
          "v0.14.2": 0.2em,
        )
        (
          // https://github.com/typst/typst/releases/tag/v23-03-21
          // https://typst.app/blog/2023/beta-oss-launch
          "2023-03-22": (special: "earlier"),
        )
        for (tag, date) in typst-tag {
          (
            (date): (
              link: "https://typst.app/docs/changelog/" + tag.trim("v", at: start),
              body: {
                set text(0.8em) if not tag.ends-with(".0")
                set text(font: "Libertinus Serif", top-edge: "cap-height", bottom-edge: "baseline") // Source Han Serif is too high
                tag
              },
              ..if tag in dy {
                (dy: dy.at(tag))
              },
            ),
          )
        }
        (
          // https://github.com/typst/typst/commit/2a5eb389b0365ab8b08dd7bf9cb9f621cf835fa5
          "2026-11-27": (special: "last update"),
        )
      },
    ),
    typst-notes: (
      joined: false,
      fill: palette.typst,
      x: 6em,
      events: (
        "2024-02-20": (
          link: "https://github.com/typst/typst/pull/3425#issuecomment-1954341630",
          body: text(0.8em, babel(
            en: [Chinese translation is useful, but \ copying proprietary design is “not great” (\#3425)],
            zh: [中文翻译很有用，但复刻专有设计还是“not great”#h(-0.5em)（\#3425）],
          )),
          dy: babel(en: -0.8em, zh: -0.4em),
        ),
        "2024-02-27": (
          link: "https://github.com/typst/typst/commit/7ed257a3c7d9aa69e9f127e78a918b862c4d4f74",
          body: babel(
            en: [#smallcaps[JSON]-based typst-docs #smallcaps[CLI] (\#3429)],
            zh: text(0.8em)[输出JSON的typst-docs命令行（\#3429）],
          ),
          dy: 0.4em,
        ),
        "2025-11-07": (
          link: "https://github.com/typst-community/typst-docs-web/discussions/38",
          body: text(0.8em, babel(
            en: [inform about \ migrating infra],
            zh: [预告构建流程\ 即将迁移],
          )),
          dy: 0.4em,
        ),
        "2026-05-06": (
          link: "https://github.com/typst/typst/commit/c190c21639312242ed634ea3192077e22bff484a",
          body: text(0.8em, babel(
            en: [migrate infra to Typst \ and open source it (\#8138)],
            zh: [迁移构建流程至Typst\ 并开源（\#8138）],
          )),
          dy: 0.3em,
        ),
      ).map(v => {
        v
        (
          from: (
            (line: "typst", stroke: (dash: "dashed")),
          ),
        )
      }),
    ),
    zh-first: (
      fill: palette.zh,
      icon: {
        show: place.with(dx: 0.5em, dy: 3em)
        set text(palette.zh)
        // To circumvent the limitation of `mirror-link` inside `html.frame`,
        // use a mirror site rather than the default site.
        show: link.with("https://typst.dev/guide/")
        text(2em, weight: "black")[中文]
        [ *(zh)*]
      },
      x: 15em,
      events: (
        "2023-03-28": (
          link: "http://ai-assets.404.net.cn/pdf/typst/typst-tutorial-cn-2023-04-08.pdf",
          body: [draft],
          dy: -0.4em,
        ),
        "2023-04-04": (
          link: "https://github.com/Zuttergutao/Typstdocs-Zh-CN-/commit/1a418f3210dda0722752511dd9dd59bea6c1e795",
          body: [init],
          dy: 0.4em,
        ),
        // The version published on https://typst.cn has not been updated since 2023-04-09
        // https://github.com/Zuttergutao/Typstdocs-Zh-CN-/commit/bef7230c441e800e7eaf666e5513da9fa12951ff
        "2023-11-28": (special: "last update"),
      ),
    ),
    "zh-0.8.0": (
      fill: palette.zh,
      x: 12em,
      events: (
        "2023-06-24": (
          link: "https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/8506922a826a61626721982d1c3eb70f2e7a9fb3",
          body: [fork],
          from: (
            (line: "typst"),
          ),
        ),
        "2023-07-01": (
          link: "https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/6128ccb2a95fc1b98c50e9859a707e57d8ecbf8d",
          from: (
            (line: "typst", date: typst-tag.at("v0.6.0")),
          ),
        ),
        "2023-09-17": (
          link: "https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/27b786d157889a53ecb7e110610ddca168ebb50a",
          from: (
            (line: "typst", date: typst-tag.at("v0.8.0")),
          ),
        ),
        // https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/002ac835ab2166e201916bf64df803d8eb21393e
        "2023-12-05": (special: "last update"),
      ),
    ),
    zh-main: (
      fill: palette.zh,
      x: 13em,
      events: (
        "2023-12-08": (
          link: "https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/719ab4b9a62360afb453cc3f5127ebfc511102a9",
          body: [rebase],
          from: (
            (line: "typst", date: typst-tag.at("v0.10.0")),
            (line: "zh-0.8.0", stroke: (dash: "dotted"), straight: true),
          ),
        ),
        "2024-10-08": (
          link: "https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/509040efe27b40a81ee0136ff59b71b4bad92986",
          body: text(0.8em, babel(
            en: [declare to \ be outdated],
            zh: [提示存在\ 过时问题],
          )),
          dy: 0.3em,
        ),
        // https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/6eb732587f4faf35291973cac798ef52ff81565d
        "2025-03-02": (special: "last update"),
      ),
    ),
    zh-web: (
      fill: palette.zh,
      x: 14em,
      events: (
        "2025-10-16": (
          link: "https://github.com/typst-doc-cn/typst-doc-cn.github.io/pull/30/changes/cc958b311f2cd889dd2d82d1fee730c824e5239d",
          body: [fork (\#30)],
          from: (
            (line: "zh-main"),
            (line: "ja-web", stroke: (dash: "dotted")),
          ),
        ),
        // https://github.com/typst-doc-cn/typst-doc-cn.github.io/pull/30/changes/da99a3e9d39f8b276a9dbdeade46414c49ea2f5a
        "2025-12-13": (special: "last update"),
      ),
    ),
    zh-l10n: (
      fill: palette.zh,
      x: 10em,
      events: (
        "2025-03-14": (
          link: "https://github.com/typst-doc-cn/docs/commit/2534918ecf2099ca442af49788de20091cc1e859",
          body: [init],
          from: (
            (line: "typst", stroke: (dash: "dotted")),
          ),
        ),
        // https://github.com/typst-doc-cn/docs/commit/b46b645975a2d9a1c31806f12fbffd992c8c7b64
        "2026-03-15": (special: "last update"),
      ),
    ),
    zh-8138: (
      fill: palette.zh,
      x: 12em,
      events: (
        "2026-09-16": (
          link: "https://github.com/typst-doc-cn/docs-8138/commit/c4d7b29a0255bdb3ac6f753669819da2838172db",
          body: [init],
          dy: -0.4em,
          from: (
            (line: "typst", stroke: (dash: "dotted")),
          ),
        ),
        "2026-09-24": (
          link: "https://github.com/typst-doc-cn/docs-8138/commit/e8a1c992cb800e489d9cc0893202c4dee3435077",
          body: [(\#1)],
          dy: 0.4em,
          from: (
            (line: "typst", stroke: (dash: "dotted")),
            // The following connections were actually committed before #1.
            (line: "zh-main", stroke: (dash: "dotted")),
            (line: "zh-l10n", stroke: (dash: "dotted")),
            (line: "ja-web", stroke: (dash: "dotted")),
          ),
        ),
        "2026-11-26": (
          link: "https://github.com/typst-doc-cn/docs-8138/commit/12984951cb81500bc7bb6795f1a54a0117a59cb1",
          body: [(\#4)],
          from: (
            (line: "typst", stroke: (dash: "dotted")),
          ),
        ),
        // https://github.com/typst-doc-cn/docs-8138/commit/8a188d57d3c14a01f19a29ce6aaefbe81f50db8e
        "2026-11-28": (special: "last update"),
      ),
    ),
    zh-阿拉丁: (
      fill: palette.zh,
      x: 9em,
      events: (
        // See the PDFs in Chinese QQ group 793548390
        "2026-10-11": (
          link: "https://qm.qq.com/q/MQO6j6jCw2",
          body: [init],
        ),
        "2026-10-17": (special: "last update"),
      ),
    ),
    ja: (
      fill: palette.ja,
      icon: {
        show: place.with(dx: 3em, dy: -2em)
        set text(palette.ja)
        show: link.with("https://typst-jp.github.io/docs/")
        grid(
          columns: 2,
          align: center + horizon,
          gutter: 0.25em,
          image("/assets/typst-jp.png", height: 2.5em),
          {
            text(2em, weight: "black")[日本語]
            [ *(ja)*]
          },
        )
      },
      x: 19em,
      events: (
        "2024-06-11": (
          link: "https://github.com/typst-jp/docs/commit/e84c3e40cee6b44c96c1f571366df74913aa860c",
          body: [fork],
          from: (
            (line: "zh-main"),
          ),
        ),
        "2024-08-19": (
          link: "https://github.com/typst-jp/docs/commit/deb3c25fbed41969af3a6dd6db89b51e2cf11998",
          body: [(\#40)],
          dy: -0.4em,
          from: (
            (line: "typst", date: typst-tag.at("v0.11.0")),
          ),
        ),
        "2024-08-25": (
          link: "https://github.com/typst-jp/docs/commit/b9e4d1aaf7b88461a156cb0cc975ba117c2aaa9d",
          body: [(\#47)],
          dy: 0.4em,
          from: (
            (line: "typst", date: typst-tag.at("v0.11.1")),
          ),
        ),
        "2024-10-23": (
          link: "https://github.com/typst-jp/docs/commit/69f9d4179b947891bcd2a7490d7677f91543c5c6",
          body: [(\#62)],
          from: (
            (line: "typst", date: typst-tag.at("v0.12.0")),
          ),
        ),
        "2025-03-29": (
          link: "https://github.com/typst-jp/docs/commit/027451a05cb2d99f45411a28d3939d629114f9e6",
          body: [(\#109)],
          dy: -0.5em,
          from: (
            (line: "typst", date: typst-tag.at("v0.13.0")),
          ),
        ),
        "2025-04-01": (
          link: "https://github.com/typst-jp/docs/commit/5c056b7f890784c3bf0677f85d33673d244b0e0a",
          body: [(\#111)],
          dy: 0.5em,
          from: (
            (line: "typst", date: typst-tag.at("v0.13.1")),
          ),
        ),
        "2025-12-05": (
          link: "https://github.com/typst-jp/docs/commit/03e95052adb314daa239402ed53b0d17b2212d2e",
          from: (
            (line: "ja-web", stroke: (dash: "dotted")),
          ),
        ),
        "2026-02-15": (
          link: "https://github.com/typst-jp/docs/commit/741ce18762a16b1c1e0cfc927107bde12d680abe",
          body: [(\#340)],
          from: (
            (line: "typst", date: typst-tag.at("v0.14.0")),
          ),
        ),
        "2026-03-09": (
          link: "https://github.com/typst-jp/docs/commit/f422f7ad70ae0dd22fe20d7e880ee8204d586572",
          from: (
            (line: "ja-web", date: "2026-03-05", stroke: (dash: "dotted")),
          ),
        ),
        "2026-05-02": (
          link: "https://github.com/typst-jp/docs/commit/fdef6bc92a1aff6c97fe027ffb2c1f1af6a3f2f6",
          from: (
            (line: "ja-web", date: "2026-04-29", stroke: (dash: "dotted")),
          ),
        ),
        "2026-09-06": (
          link: "https://github.com/typst-jp/docs/commit/0395a2046252b9ad431a9471a864fede4b8500bb",
          body: [(\#415)],
          from: (
            (line: "typst", date: typst-tag.at("v0.14.1")),
          ),
        ),
        "2026-10-02": (
          link: "https://github.com/typst-jp/docs/commit/3cab60eb3b76db0472258fe8e24ef92e249ae440",
          body: [(\#437)],
          from: (
            (line: "typst", date: typst-tag.at("v0.14.2")),
          ),
        ),
        "2026-10-26": (
          link: "https://github.com/typst-jp/docs/commit/9d3912fc1e0a3823d07d82a502b5de151ca02ff2",
          from: (
            (line: "ja-web", stroke: (dash: "dotted")),
          ),
        ),
        // https://github.com/typst-jp/docs/commit/ba0cbf8e6e0609d159f6d098eef2422e4bc145d3
        "2026-11-26": (special: "last update"),
      ),
    ),
    ja-notes: (
      fill: palette.ja,
      x: 22.5em,
      joined: false,
      events: (
        "2024-08-26": (
          link: "https://github.com/typst-jp/docs/issues/54",
          body: babel(
            en: [consider building a new \ static site generator (\#54)],
            zh: [考虑另外开发网站生成器（\#54）],
          ),
          from: (
            (line: "typst-notes", date: "2024-02-20", straight: false),
            (line: "ja"),
          ).map(v => v + (stroke: (dash: "dashed"))),
        ),
      ),
    ),
    ja-web: (
      fill: palette.ja,
      x: 22.5em,
      events: (
        "2025-04-12": (
          link: "https://github.com/typst-jp/docs/commit/c5148769cf3d2a12dd7ff9d240a44d7b925f37f9",
          body: babel(
            en: [migrate to \ Hono #smallcaps[JSX] (\#117)],
            zh: [迁移到Hono JSX（\#117）],
          ),
          from: (
            (line: "ja"),
            (line: "ja-notes", stroke: (dash: "dashed"), straight: true),
          ),
        ),
        "2025-09-21": (
          link: "https://github.com/typst-community/typst-docs-web/commit/7618dd58a6900085ec0f268ef7a393f303a278a8",
          body: babel(
            en: [refactor out as \ typst-docs-web],
            zh: [拆分出typst-docs-web],
          ),
        ),
        // https://github.com/typst-community/typst-docs-web/commit/b89b2bbd507db43545ea137b6c15af1669efda82
        "2026-10-25": (special: "last update"),
      ),
    ),
    es-AR: (
      fill: palette.es-AR,
      icon: {
        show: place.with(dx: -2.5em - 0.25em / 2, dy: -6em)
        set text(palette.es-AR.darken(5%))
        show: link.with("https://jassielof.github.io/typst/")
        grid(
          columns: 2,
          align: left + bottom,
          gutter: 0.25em,
          image("/assets/typst-jassielof.svg", height: 2.5em),
          {
            set text(font: "Libertinus Serif") // Source Han Serif is too wide
            [*(es-AR)* \ ]
            text(1.5em, weight: "black")[español \ rioplatense]
          },
        )
      },
      x: 26em,
      events: (
        "2026-09-30": (
          link: "https://github.com/typst/typst/commit/796b0804acc79df959bf363138e32cbae95003c9",
          body: [fork],
          from: (
            (line: "typst"),
          ),
        ),
        "2026-10-11": (
          link: "https://github.com/jassielof/typst/commit/aea6860d12983074e136d52cba30870628daaaa9",
          from: (
            (line: "typst"),
          ),
        ),
        // https://github.com/jassielof/typst/commit/bc677ef99b46db44b66e6155e083a6c6a31c517e
        "2026-11-07": (special: "last update"),
      ),
    ),
    ru: (
      fill: palette.ru,
      icon: {
        show: place.with(dx: -0.5em, dy: -3.3em)
        set text(palette.ru)
        show: link.with("https://typst-gost.ru/docs/typst")
        grid(
          columns: 2,
          align: left + top,
          gutter: 0.25em,
          image("/assets/typst-gost.svg", height: 2.5em),
          {
            v(0.05em)
            set text(font: "Libertinus Serif", top-edge: "x-height") // Source Han Serif is too wide
            [*(ru)* \ ]
            h(-0.3em)
            text(2em, weight: "black")[русский]
          },
        )
      },
      x: 30em,
      events: (
        "2026-11-21": (
          link: "https://github.com/typst-gost/website/commit/debc0ad9e399a3f293446c7ff6020a6696b7a994",
          body: [add (\#71)],
          from: (
            (line: "typst", stroke: (dash: "dotted")),
          ),
        ),
        // https://github.com/typst-gost/website/commit/fb95ccd6f9075fc7a26bac0d496b30eb54c2173d
        "2026-11-22": (special: "last update"),
        // It's actually 2026-11-21, but we can't add two identical keys in a dictionary.
      ),
    ),
  )

  let date-start = {
    let y = parse-date(timelines.typst.events.keys().first()).year()
    datetime(year: y, month: 1, day: 1)
  }
  let date-end = {
    let y = parse-date(timelines.typst.events.keys().last()).year()
    datetime(year: y + 1, month: 1, day: 1)
  }

  let dy = 15em // Δy per year
  let full-x = 40em

  let as-y(date) = {
    let days = (parse-date(date) - date-start).days()
    days / 365 * dy
  }

  // Put icons
  for line in timelines.values() {
    if "icon" in line {
      place(dx: line.x, dy: as-y(line.events.keys().first()), line.icon)
    }
  }

  // Draw lines
  place(dy: as-y(today), {
    line(length: full-x, stroke: (dash: (12pt, 6pt), paint: gray))
    place(right + horizon, dy: -0.1em, dx: -2em, {
      show: box.with(fill: white, inset: 0.5em)
      babel(en: [today], zh: [今日])
    })
  })
  for line in timelines.values() {
    let joined = line.at("joined", default: true)
    if joined {
      place(dx: line.x, std.line(
        start: (0pt, as-y(line.events.keys().first())),
        end: (0pt, as-y(line.events.keys().last())),
        stroke: line.fill,
      ))
    }

    let first-event = true
    for (date, event) in line.events {
      if "special" in event {
        assert(joined, message: "special points are only supported for joined lines")
        assert.eq(event.keys(), ("special",), message: repr(event.keys()) + " are not supported for special points")
        let y = as-y(date)
        if event.special == "last update" {
          place(dx: line.x, std.line(
            start: (0pt, y),
            end: (0pt, y + 2em),
            stroke: gradient.linear(dir: ttb, line.fill, line.fill.transparentize(100%)),
          ))
        } else if event.special == "earlier" {
          place(dx: line.x, std.line(
            start: (0pt, y),
            end: (0pt, y - 2em),
            stroke: gradient.linear(dir: btt, line.fill, line.fill.transparentize(100%)),
          ))
        } else {
          panic("unknown special point: " + event.special)
        }
      }

      if "from" in event {
        for from in event.from {
          let end-x = line.x
          let end-y = as-y(date)

          let start-x = timelines.at(from.line).x
          let start-y = if "date" in from {
            as-y(from.date)
          } else {
            calc.min(
              as-y(timelines.at(from.line).events.keys().last()),
              end-y,
            )
          }

          let delta-y = end-y - start-y
          let delta-x-dir = if end-x > start-x { 1 } else { -1 }

          let straight = from.at("straight", default: not joined)
          // Joined lines default to curves.

          place(curve(
            curve.move((start-x, start-y)),
            if straight {
              curve.line((end-x, end-y))
            } else {
              curve.cubic(
                (
                  start-x + 1em * delta-x-dir,
                  start-y + calc.max(1em, delta-y * 0.2),
                ),
                if first-event {
                  (
                    end-x,
                    end-y - calc.max(2em, delta-y * 0.8),
                  )
                } else {
                  (
                    end-x - 1em * delta-x-dir,
                    end-y - calc.max(2em, delta-y * 0.4),
                  )
                },
                (end-x, end-y),
              )
            },
            stroke: {
              (paint: line.fill.transparentize(50%))
              from.at("stroke", default: none)
            },
          ))
        }
      }

      first-event = false
    }
  }

  // Draw points and put icons over the lines
  for line in timelines.values() {
    let side = line.at("body-side", default: right)

    for (date, event) in line.events {
      if "special" in event {
        continue
      }

      let body = event.at("body", default: none)
      let link = link.with(event.link)
      place(dy: as-y(date), dx: line.x, {
        place(center + horizon, link(circle(radius: 0.15em, fill: line.fill)))
        if body != none {
          place(
            side.inv() + horizon,
            dx: 0.5em * if side == right { 1 } else { -1 },
            dy: event.at("dy", default: 0em),
            {
              set par(leading: 0.45em)
              set text(luma(20%))
              set text(top-edge: "ascender", bottom-edge: "descender") if lang == "zh"
              place(center + horizon, box(
                fill: white.transparentize(20%),
                radius: 0.25em,
                inset: 0.125em,
                hide(body),
              ))
              link(body)
            },
          )
        }
      })
    }
  }

  grid(
    columns: (full-x,),
    rows: (dy,),
    stroke: (y: gray),
    ..range(date-start.year(), date-end.year()).map(year => {
      set align(right)
      show: box.with(inset: (y: 1em, x: 2em))
      set text(2em, font: "Libertinus Serif") // Source Han Serif somehow does not look well
      [#year]
    })
  )
}

#let figure-translations(lang: "en") = {
  show figure: it => {
    let body = html.frame(it.body)
    let height = measure(body).height / 1em.to-absolute()
    html.figure(
      // Make the figure body horizontally scrollable and occupy page paddings on narrow screens
      style: "margin-inline: 0; max-width: 100%; height: {}em".replace("{}", str(height)),
      html.div(
        style: "max-width: 100%; position: absolute; left: 0; overflow-x: auto;",
        html.div(style: "width: fit-content; padding-inline: calc(10vw + 3em);", body),
      ),
    )
  }
  figure(build-diagram(lang: lang))
}

#show: news-template.with(
  date: today,
  title: "A chronicle of Typst documentation translations",
  lang: "en",
  tags: ("docs",),
  description: "The timeline of the official documentation and zh, ja, es-AR, ru community translations.",
)

English is the current lingua franca, yet non-native English speakers outnumber native English speakers. Therefore, there is a persistent need to read technical documents in one's native language. For Typst in particular, localizing the documentation is especially important, because #link("https://www.w3.org/International/typography/gap-analysis/language-matrix.html")[languages and writing systems have varying typographic conventions]. The official English documentation cannot cover all possible variations.

However, Typst is still at #link("https://0ver.org/")[v0]. Many features are still changing, so the documentation is not suitable for massive translation or localization. Nevertheless, community documentation projects in various languages continue to emerge:

- Original works:

  - #link("https://typst-doc-cn.github.io/tutorial/")[小蓝书 The Raindrop-Blue Book] (#lang-tag("zh"), 2024--2026, PDF + website, Apache-2.0)
  - #link("https://github.com/ToniGL68/ayuda-typst")[Manual de Typst en español - Primeros pasos] (#lang-tag("es-EU"), 2025, PDF)
  - #link("https://github.com/CRStefano/Typst-Handbook-A-Comprehensive-Guide")[Typst: From Zero to Hero] (#lang-tag("it-IT") + #lang-tag("en-GB"), 2026, PDF, CC0-1.0)
  - …

  #figure-original-works-covers

- Translations of the official documentation:

  (Most texts and dots in the following figure contain links. Click them for details.)

  #figure-translations(lang: "en")

Translations of the official documentation can be further divided into three categories according to their infrastructure:

// Note that the English version of the following paragraphs contains less information than the Chinese version, as the exact English translation would be too lengthy.

- *Standalone* (*not connected* to Typst in the figure above)

  This approach creates PDF files directly with Typst, MS Word, etc. This is the simplest approach; however, it is not connected to the upstream Typst repository, so it is hard to merge upstream changes. In the early stages of a translation, this approach is often adopted.

  Translations using this approach:
  - zh: the #link("https://github.com/Zuttergutao/Typstdocs-Zh-CN-")[earliest Chinese translation] for Typst \~0.1 by Zuttergutao (aka. CASEA), Mathlab, et al. in 2023, and the translation by 阿拉丁 of Minzu University of China in 2026, uploaded to the #link("https://typst-doc-cn.github.io/guide/#用户社区:~:text=QQ：主群 793548390")[Chinese QQ group] after the existing Chinese documentation had become outdated

- *Fork-based* (connected to Typst by *solid lines* in the figure above)

  This approach forks the upstream Typst repository for translation and uses `git merge` to sync updates. It is harder to set up since building the docs requires compiling complex Rust programs. However, by retaining the full Typst history, syncing is more stable and reliable. Even so, it still requires #link("https://github.com/typst-jp/docs/blob/main/.github/workflows/merge-upstream.yml")[a few technical steps], as merge conflicts can occur in files irrelevant to translation.

  Translations using this approach:
  - zh: #link("https://typst-doc-cn.github.io/docs/")[Chinese community's translation for Typst \~0.10]
  - #lang-tag("ja"): #link("https://typst-jp.github.io/docs/")[Japanese community's translation]
  - #lang-tag("es-AR"): #link("https://jassielof.github.io/typst/")[Jassiel's Rioplatense Spanish translation]

- *Hybrid* (connected to Typst by *dotted lines* in the figure above)

  This approach imports upstream content but uses translation-friendly methods instead of forking. Typically, the translatable texts are extracted and exported as dedicated files (e.g., a TOML table or Typst dictionary mapping text locations to content), translated, and re-imported to build the docs. When syncing upstream, it only requires resolving conflicts in these exported files, avoiding irrelevant conflicts and making it easier than fork-based translation.

  Ironically, no hybrid translation has ever synced with a new Typst version. This is because the export format must be designed from scratch, and none has outlived a Typst release.

  Translations using this approach:
  - zh: Chinese community's #link("https://github.com/typst-doc-cn/docs")[translation for Typst \~0.13 (typst-docs-l10n)] and the #link("https://typst-doc-cn.github.io/docs-8138/")[translation for Typst \~0.15 (docs-8138)]
  - #lang-tag("ru"): #link("https://typst-gost.ru/docs/typst")[Typst Gost's recently added Russian translation]

Among the three, fork-based translation is the most common at present; its history is presented year by year below.

= A chronicle of fork-based translations

(The Typst release dates below follow the official changelog, and other dates are in UTC+8)

== 2023

*Typst began making public releases, and the Chinese community started translating.*

+ 🔵 #link("https://typst.app/docs/changelog/0.1.0/")[Typst v0.1.0] was released on 2023-04-04. There were also a few #link("https://typst.app/docs/changelog/earlier/")[earlier versions] in the months before that.

+ 🔵 #link("https://typst.app/docs/changelog/0.5.0/")[Typst v0.5.0] was released on 2023-06-09.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/8506922a826a61626721982d1c3eb70f2e7a9fb3")[2023-06-24 `8506922`]: cloned the official Typst repository, modified the typst-docs crate, reverse-engineered templates and static assets from the official documentation, and created Typst中文文档 (Typst Chinese Documentation).

+ 🔵 #link("https://typst.app/docs/changelog/0.6.0/")[Typst v0.6.0] was released on 2023-06-30.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/6128ccb2a95fc1b98c50e9859a707e57d8ecbf8d")[2023-07-01 `6128ccb`]: merged upstream, updating to Typst v0.6.0.

+ 🔵 #link("https://typst.app/docs/changelog/0.7.0/")[Typst v0.7.0] was released on 2023-08-07, and #link("https://typst.app/docs/changelog/0.8.0/")[Typst v0.8.0] on 2023-09-13.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/27b786d157889a53ecb7e110610ddca168ebb50a")[2023-09-17 `27b786d`]: skipped Typst v0.7.0 and “rewrote based on 0.8”, thereby updating to Typst v0.8.0.

+ 🔵 #link("https://typst.app/docs/changelog/0.9.0/")[Typst v0.9.0] was released on 2023-10-31, and #link("https://typst.app/docs/changelog/0.10.0/")[Typst v0.10.0] on 2023-12-04.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/002ac835ab2166e201916bf64df803d8eb21393e")[2023-12-05 `002ac83`]: the last update on the `0.8.0` branch.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/719ab4b9a62360afb453cc3f5127ebfc511102a9")[2023-12-08 `719ab4b`]: created a new branch to update to Typst v0.10.0.

== 2024

*The Chinese translation attracted outside attention and became outdated. The Japanese community started translating, initially cloning the Chinese community's repository, and later actively syncing with new Typst versions.*

+ 🔵 When the Typst team #link("https://github.com/typst/typst/pull/3425#issuecomment-1954341630")[discussed \#3425 on 2024-02-20], they said, “the situation with the Chinese translation is suboptimal, but we see how it is useful and it clearly indicates that it is not official. But it's still not great that they copied the design and sources 1-1.”

+ 🔵 Typst merged #link("https://github.com/typst/typst/commit/7ed257a3c7d9aa69e9f127e78a918b862c4d4f74")[2024-02-27 `7ed257a` (\#3429)]: Jacob Hummer from the United States added a CLI to the typst-docs crate that generates HTML-in-JSON representation of the documentation, which can be used to build websites; however, it was not used to build the official documentation.

+ 🔵 #link("https://typst.app/docs/changelog/0.11.0/")[Typst v0.11.0] was released on 2024-03-15, and #link("https://typst.app/docs/changelog/0.11.1/")[Typst v0.11.1] on 2024-05-17.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/e84c3e40cee6b44c96c1f571366df74913aa860c")[2024-06-11 `e84c3e4`]: forked the Chinese community's repository and created Typstドキュメント (Typst Documentation); later clarified to be Typstドキュメント日本語版 (Typst Japanese Documentation).

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/deb3c25fbed41969af3a6dd6db89b51e2cf11998")[2024-08-19 `deb3c25` (\#40)]: merged upstream, updating to Typst v0.11.0.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/b9e4d1aaf7b88461a156cb0cc975ba117c2aaa9d")[2024-08-25 `b9e4d1a` (\#47)]: merged upstream, updating to Typst v0.11.1.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/issues/54")[created \#54 on 2024-08-26], noted the official Typst team's concerns about the website design and sources in #link("https://github.com/typst/typst/pull/3425#issuecomment-1954341630")[\#3425], and considered developing their own static site generator to avoid copyright disputes.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/509040efe27b40a81ee0136ff59b71b4bad92986")[2024-10-08 `509040e`]: warned that “this tutorial has outdated content; for more detailed tutorials, please read #link("https://typst-doc-cn.github.io/tutorial/")[The Raindrop-Blue Book] and the #link("https://typst-doc-cn.github.io/guide/")[Typst Chinese Community Guide FAQ]”.

+ 🔵 #link("https://typst.app/docs/changelog/0.12.0/")[Typst v0.12.0] was released on 2024-10-18.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/69f9d4179b947891bcd2a7490d7677f91543c5c6")[2024-10-23 `69f9d41` (\#62)]: merged upstream, updating to Typst v0.12.0.

== 2025

*The Chinese translation stalled, and the Chinese community shifted to other sites. The Japanese translation continued, with both content and styling evolving.*

+ 🔵 #link("https://typst.app/docs/changelog/0.13.0/")[Typst v0.13.0] was released on 2025-02-19.

+ 🐼 Chinese community #link("https://github.com/typst-doc-cn/typst-doc-cn.github.io/commit/6eb732587f4faf35291973cac798ef52ff81565d")[2025-03-02 `6eb7325`]: the last update to this repository, removing the _Chinese User Guide_ as it had been migrated to the #link("https://typst-doc-cn.github.io/guide/")[Chinese community guide].

+ 🔵 #link("https://typst.app/docs/changelog/0.13.1/")[Typst v0.13.1] was released on 2025-03-07.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/027451a05cb2d99f45411a28d3939d629114f9e6")[2025-03-29 `027451a` (\#109)]: merged upstream, updating to Typst v0.13.0.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/5c056b7f890784c3bf0677f85d33673d244b0e0a")[2025-04-01 `5c056b7` (\#111)]: merged upstream, updating to Typst v0.13.1.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/c5148769cf3d2a12dd7ff9d240a44d7b925f37f9")[2025-04-12 `c514876` (\#117)]: in response to #link("https://github.com/typst-jp/docs/issues/54")[\#54] created earlier, developed a static site generator with Hono JSX, replacing the one reverse-engineered from the official documentation.

+ 🗻 Japanese community #link("https://github.com/typst-community/typst-docs-web/commit/7618dd58a6900085ec0f268ef7a393f303a278a8")[2025-09-21 `7618dd5`]: extracted the static site generator into the reusable typst-docs-web repository.

+ 🔵 #link("https://typst.app/docs/changelog/0.14.0/")[Typst v0.14.0] was released on 2025-10-24, #link("https://typst.app/docs/changelog/0.14.1/")[Typst v0.14.1] on 2025-12-03, and #link("https://typst.app/docs/changelog/0.14.2/")[Typst v0.14.2] on 2025-12-12.

+ 🔵 Typst team informed the community on #link("https://github.com/typst-community/typst-docs-web/discussions/38")[2025-11-07] that they were in the process of migrating the documentation to Typst, and they had no plans to continue supporting the JSON output for the time being.

== 2026

*The Japanese translation proceeded steadily, though slightly behind the latest Typst versions. Typst migrated its documentation infrastructure to Typst, and Spanish translation started later.*

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/741ce18762a16b1c1e0cfc927107bde12d680abe")[2026-02-15 `741ce18` (\#340)]: merged upstream, updating to Typst v0.14.0.

+ 🔵 Typst merged #link("https://github.com/typst/typst/commit/c190c21639312242ed634ea3192077e22bff484a")[2026-05-06 `c190c21` (\#8138)]: migrated the documentation infrastructure to Typst, and dropped JSON support.

+ 🔵 #link("https://typst.app/docs/changelog/0.15.0/")[Typst v0.15.0] was released on 2026-06-15, and #link("https://typst.app/docs/changelog/0.15.1/")[Typst v0.15.1] on 2026-07-17.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/0395a2046252b9ad431a9471a864fede4b8500bb")[2026-09-06 `0395a20` (\#415)]: merged upstream, updating to Typst v0.14.1.

+ 🧉 Jassiel #link("https://github.com/typst/typst/commit/796b0804acc79df959bf363138e32cbae95003c9")[2026-09-30 `796b080`]: created _Documentación de Typst en español rioplatense_ (Typst documentation in Rioplatense Spanish) based on the Typst infrastructure.

+ 🗻 Japanese community #link("https://github.com/typst-jp/docs/commit/3cab60eb3b76db0472258fe8e24ef92e249ae440")[2026-10-02 `3cab60e` (\#437)]: merged upstream, updating to Typst v0.14.2.

= Random comments

The Japanese community has been the most diligent in translating. Just look at the #link("https://github.com/typst-jp/docs/pulls?q=is%3Apr")[300+ pull requests] in their repository! Open any pull request titled `/docs/…`の翻訳/再翻訳 (translating/re-translating `/docs/…`), and you will find the translation reviewed by multiple people, sometimes refined through several rounds.

The Chinese community formed very early, but it still has no logo. People #link("https://github.com/typst-doc-cn/guide/discussions/85")[have discussed it again and again], but consensus was never reached.

Besides the systematic documentation covered in this article, there are also Q&A collections and documentation on individual topics. Examples include the #link("https://sitandr.github.io/typst-examples-book/book/")[Typst Examples Book], the #link("https://typst-doc-cn.github.io/guide/FAQ.html")[FAQ collection] on the Chinese community's guide site, and #link("https://ydx-2147483647.github.io/typst-set-font/")[typst-set-font] about configuring Chinese fonts.

---

_This page was later #link("https://forum.typst.app/t/a-chronicle-of-typst-documentation-translations/10330")[forwarded] to the forum by #link("https://forum.typst.app/u/y.d.x")[Y.D.X.]._
