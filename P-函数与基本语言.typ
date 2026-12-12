// 修改这里,就能更新封面信息
#let book-title = "MathAnalysisNotes"
#let book-subtitle = "函数与基本语言"
#let author-name = "Martin"
#let edition = "version 0.1"

#set document(title: book-title, author: author-name)
#set page(paper: "a4", margin: 2.5cm, numbering: none)
#set text(
  lang: "zh",
  region: "cn",
  font: (
    "New Computer Modern", // 1. 英文与数字优先用经典学术衬线体（自带,无需安装）
    "Songti SC",           // 2. macOS 系统自带：宋体-简（华文宋体）
    "STSong",              // 3. macOS / Office 常见：华文宋体
    "Source Han Serif SC", // 4. 思源宋体
    "Noto Serif CJK SC",   // 5. Linux / Google 同源：思源宋体
    "SimSun",              // 6. Windows 系统自带：中易宋体
  ),
  size: 11pt
)
#set heading(numbering: "1.1")

// 封面
#v(4cm)
#align(center)[
  #text(size: 30pt, weight: "bold")[#book-title]

  #v(0.8cm)
  #text(size: 18pt)[#book-subtitle]

  #v(4cm)
  #text(size: 13pt)[#author-name]

  #v(0.5cm)
  #edition
]
#pagebreak()

// 自动目录：显示“篇”和“章”两级
#outline(title: [目录], depth: 4)
#pagebreak()

// 正文从第 1 页开始编号
#set page(numbering: "1", number-align: center)
#counter(page).update(1)


// 放在 shared/template.typ 中,替换掉原来的 hl 定义：
#let hl(color: rgb("#fef08a"), body) = {
  // 让高亮块内部的数学公式也自动加上同色背景盒
  show math.equation: it => box(
    fill: color,
    outset: (y: 2.5pt), // 上下稍微外扩一点,和两边汉字的高亮高度完美对齐
    it
  )
  highlight(fill: color, body)
}

// 放在 shared/template.typ 中,替换掉原来的 hl 定义：
#let hlo(color: rgb("#fab27e"), body) = {
  show math.equation: it => box(
    fill: color,
    outset: (y: 1.5pt), // 微调到与中文 highlight 齐平
    it
  )
  highlight(
    fill: color,
    top-edge: "ascender",
    bottom-edge: "descender",
    body
  )
}

// 放在 shared/template.typ 中,替换掉原来的 hl 定义：
#let hlb(color: rgb("#32c3f8b8"), body) = {
  // 让高亮块内部的数学公式也自动加上同色背景盒
  show math.equation: it => box(
    fill: color,
    outset: (y: 2.5pt), // 上下稍微外扩一点,和两边汉字的高亮高度完美对齐
    it
  )
  highlight(fill: color, body)
}

// 通用方框宏：默认白底黑框、带微圆角和舒适内边距
#let mybox(bg: white, border: black, body) = block(
  fill: bg,
  stroke: 0.8pt + border,
  radius: 4pt,
  inset: 12pt,
  width: 100%,
  body
)

#let bluebar(
  bg: rgb("#f0f9ff"),
  stroke: (left: 3.5pt + rgb("#38bdf8")),
  body
) = block(
  width: 100%,
  fill: bg,
  stroke: stroke,
  inset: (left: 12pt, right: 10pt, y: 10pt),
  radius: (right: 4pt),
  body
)



= 实数、集合与区间
== 实数与常用数集 
#h(2em) 本节沿用高中阶段的实数概念,整理其分类和基本性质,不展开实数系统的构造.
=== 实数、有理数与无理数 <sec:111>
#h(2em) #strong[本册的所有研究都建立在#hl[实数(real number)]之上的,所以我们不可避免的要引入实数的概念.]\
#h(2em) 实数分为#strong[有理数(rational number)]和#strong[无理数(irrational number)]两个部分,有理数是可以被表示为两个整数比的数;\

#bluebar[
#h(2em) 即,若一个数$r$满足
$ r=p/q #h(1em) (p,q"均为整数",q!=0) $
#h(2em) 那么我们就称$r$是有理数\
]

#h(2em) 反之,无法写成以上形式的实数就是无理数,#hl[有理数和无理数统称为实数],$3/2,1,pi,e,-e$都是一些常见的实数.
=== 实数的运算与大小关系
#bluebar( stroke: (left: 3.5pt + rgb("#f2f838")) )[

#h(2em) 公理: 对于两个实数,对其进行和、积运算的结果依然是实数,此条规则是在实数公理系统中有定义的,不必证明.\
#h(2em) 性质1: $a<b => a+c<b+c$\
#h(2em) 性质2: $a<b,c>0 => a c < b c$\
#h(2em) 性质3: $a<b,c<0 => a c > b c$\

]

#h(2em) 也就是两边加同一个数,大小关系不变;乘同一个正数,不等号方向不变;乘同一个负数,不等号方向反转;在证明以上三条性质之前,我们需要引入"$<$".\

#bluebar[
#h(2em) #strong[基本事实]
$ a<b <=> b-a>0(b-a in RR^+) $
]
\

#mybox[
#h(2em) 下面对#hl[性质1(加法保序性)]:$a<b => a+c<b+c$进行证明:\
#h(2em) #hlb[ #strong[证明]]\
#h(2em) 由$a<b$的定义可知:
$ b-a in RR^+ $
#h(2em) 由实数上的加法结合律和逆元性质可知:
$ (b+c)-(a+c)=b+c-a-c=b-a in RR^+ $
#h(2em) 由大小关系与差的正负之间的联系,得到:
$ a+c<b+c $
]

#mybox[
#h(2em) 下面对#hl[性质2(正数乘法保序性)]:$a<b,c>0 => a c < b c$进行证明:\
#h(2em) #hlb[ #strong[证明]]\
#h(2em) 由已知条件可知:
$ b-a in RR^+ ,c in RR^+ $
#h(2em) 根据正数乘法封闭性公理,两个正数的乘积仍为正数:
$ (b-a) c in RR^+ $
#h(2em) 由乘法分配律展开得:
$ b c - a c in RR^+ $
#h(2em) 由大小关系与差的正负之间的联系,得到:
$ a c < b c $
]

#mybox[
#h(2em) 下面对#hl[性质3(负数乘法反序性)]:$a<b,c<0 => a c > b c$进行证明:\
#h(2em) #hlb[ #strong[证明]]\
#h(2em) 由已知条件可知:
$ -c in RR^+,b-a in RR^+ $
#h(2em) 根据正数乘法封闭性公理,两者相乘为正数:
$ (b-a) (-c) in RR^+ $
#h(2em) 利用$(-1) (-1)=1$与分配律,化简得到:
$ (b-a) (-c)=a c - b c in RR^+ $
#h(2em) 由大小关系与差的正负之间的联系,得到:
$ a c>b c $
]
=== 常用数集
#align(center)[
  #table(
    columns: (1.2fr, 1.5fr, 2.5fr),
    stroke: none,          // 先清空所有默认网格线
    inset: (x: 10pt, y: 8pt),
    align: (center, left, left),

    // 1. 顶部粗线
    table.hline(stroke: 1.5pt + black),
    table.header(          // 使用 table.header 可以在跨页时自动重复表头！
      [*集合符号*], [*名称*], [*特征/例子*]
    ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [$NN$], [自然数集\ Natural Number Set], [${0,1,2,3...}$],
    [$ZZ$], [整数集\ Zahlen(德语)], [${...-2,-1,0,1,2...}$],
    [$QQ$], [有理数集\ Quotient], [见上文定义(@sec:111)],
    [$RR$], [实数集\ Real Number Set], [见上文定义(@sec:111)],

    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
]

== 集合的运算
#h(2em) 注意:本章固定全集为$U$,并设$A,B,C subset.eq U$,所有补集均相对于$U$而言.
=== 集合运算的定义
#h(2em) 下面定义四种常见的集合运算
#bluebar[
#h(2em) #strong[定义]
#align(center)[
  #table(
    columns: (0.8fr, 1.8fr, 2fr),
    stroke: none,          // 先清空所有默认网格线
    inset: (x: 12pt, y: 8pt),
    align: (center, left, left),

    // 1. 顶部粗线
    table.hline(stroke: 1.5pt + black),
    table.header(          // 使用 table.header 可以在跨页时自动重复表头！
      [*运算*], [*定义*], [*说明*]
    ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [$A inter B$], [$A inter B:={x | x in A and x in B}$], [$"取交集"$],
    [$A union B$], [$A union B := {x | x in A or x in B}$], [$"取并集"$],
    [$overline(A)$], [$overline(A) := {x in U | x in.not A} = U without A$], [$"取补集"$],
    [$A without B$], [$A without B := {x | x in A and x in.not B}$], [$"取差集"$\ $"属于"A"但不属于"B"的元素组成的集合"$],
    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
]
]


// 封装 4 种集合运算的 Venn 图绘制函数
#import "@preview/cetz:0.3.4"
// 封装 4 种集合运算的 Venn 图绘制函数（像素级对齐修正版）
#let draw-venn(mode, title) = cetz.canvas(length: 0.78cm, {
  import cetz.draw: *
  let hi-fill = rgb("#bfdbfe")       // 运算结果高亮填充色（清爽天空蓝）
  let border-col = rgb("#1e40af")    // 集合圆圈深蓝描边
  let u-border = gray.darken(30%)    // 全集 U 外框颜色

  let d = 0.65                       // 左右圆心距原点的半距
  let r = 1.1                        // 圆半径

  // 1. 绘制全集 U 底框
  rect(
    (-2.7, -1.65), (2.7, 1.65),
    fill: if mode == "comp" { hi-fill } else { white },
    stroke: 0.9pt + u-border,
    radius: 3pt
  )
  content((2.35, 1.3), text(size: 8.5pt, fill: u-border)[$U$])

  // 2. 根据不同运算模式绘制蓝色高亮区域
  if mode == "union" {
    circle((-d, 0), radius: r, fill: hi-fill, stroke: none)
    circle((d, 0), radius: r, fill: hi-fill, stroke: none)
  } else if mode == "inter" {
    // 精确计算两圆交点角度 theta = arccos(d / r) 与纵坐标 y0
    let theta = calc.acos(d / r)
    let y0 = calc.sqrt(r * r - d * d)
    // 从上交点 (0, y0) 出发，沿左圆右弧画到下交点 (0, -y0)，再沿右圆左弧闭合回上交点
    merge-path(fill: hi-fill, stroke: none, {
      arc((0, y0), start: theta, stop: -theta, radius: r)
      arc((0, -y0), start: 180deg + theta, stop: 180deg - theta, radius: r)
    })
  } else if mode == "diff" {
    circle((-d, 0), radius: r, fill: hi-fill, stroke: none)
    circle((d, 0), radius: r, fill: white, stroke: none)
  } else if mode == "comp" {
    circle((0, 0), radius: 1.15, fill: white, stroke: none)
  }

  // 3. 在最上层统一绘制清晰的集合边界圆与字母标签
  if mode == "comp" {
    circle((0, 0), radius: 1.15, fill: none, stroke: 1.3pt + border-col)
    content((0, 0), text(size: 9.5pt)[$A$])
    content((-1.85, -1.05), text(size: 9.5pt, fill: border-col)[$overline(A)$])
  } else {
    circle((-d, 0), radius: r, fill: none, stroke: 1.2pt + border-col)
    circle((d, 0), radius: r, fill: none, stroke: 1.2pt + border-col)
    content((-1.15, 0), text(size: 9.5pt)[$A$])
    content((1.15, 0), text(size: 9.5pt)[$B$])
  }

  // 4. 底部图题标注
  content((0, -2.15), text(size: 9.5pt, fill: black)[#title])
})
// ==================== 4 种集合运算 Venn 图 2×2 矩阵排版 ====================
#align(center)[
  #block(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: (x: 10pt, y: 14pt),
    breakable: false,
  )[
    #grid(
      columns: (1fr, 1fr),
      row-gutter: 16pt,
      column-gutter: 12pt,

      draw-venn("inter", [1. 交集 $A inter B$（公共部分）]),
      draw-venn("union", [2. 并集 $A union B$（全部合并）]),
      draw-venn("comp",  [3. 补集 $overline(A) = U without A$（全集剩余部分）]),
      draw-venn("diff",  [4. 差集 $A without B = A inter overline(B)$（属于 $A$ 但不属于 $B$）]),
    )
  ]
]

=== 集合运算的性质
#h(2em) 对于集合的运算,有以下性质
#bluebar( stroke: (left: 3.5pt + rgb("#f2f838")) )[

#h(2em) 1:交换律与结合律\
#h(4em) $A inter B = B inter A$\
#h(4em) $A union B = B union A$\
#h(4em) $(A inter B) inter C  = A inter (B inter C)$\
#h(4em) $(A union B) union C  = A union (B union C)$\

#h(2em) 2:分配律与吸收律\
#h(4em) $A inter (B union C) = (A inter B) union (A inter C)$\
#h(4em) $A union (B inter C) = (A union B) inter (A union C)$\
#h(4em) $A inter(A union B)=A$\
#h(4em) $A union(A inter B)=A$\

#h(2em) 3:德摩根律\
#h(4em) $overline(A union B)=overline(A) inter overline(B)$\
#h(4em) $overline(A inter B)=overline(A) union overline(B)$\

#h(2em) 4:与包含关系、差集的联系\
#h(4em) $A subset.eq B <=> A inter B = A <=> A union B =B$\
#h(4em) $A without B = A inter overline(B)$

#h(2em) 5:互补律\
#h(4em) $A inter overline(A) = emptyset$\
#h(4em) $A union overline(A) = U$

#h(2em) 6:幂等律\
#h(4em) $A inter A = A$\
#h(4em) $A union A = A$

#h(2em) 7:双重补集律\
#h(4em) $overline(overline(A))=A$
]
#h(2em) 注意到,以上7条或者更多类似于这样的集合性质都不是公理,需要被严格证明,这就牵扯到一种重要的证明方法,#hl[回归本质,即:定义],如下是对于德摩根律的两个证明：
#mybox[
#h(2em) 下面对#hl[德摩根律1]:$overline(A union B)=overline(A) inter overline(B)$进行证明:\
#h(2em) #hlb[ #strong[证明]]\
$
"任取"x in U\
x in overline(A union B)
  &<=> x in.not (A union B) \
  &<=> x in.not A and x in.not B \
  &<=> x in overline(A) and x in overline(B) \
  &<=> x in overline(A) inter overline(B)
$
#h(2em) 由于$x in U$是任意的,两边集合具有完全相同的元素,因此两集合相等,得到:
$ overline(A union B)=overline(A) inter overline(B) $
]
#mybox[
#h(2em) 下面对#hl[德摩根律2]:$overline(A inter B)=overline(A) union overline(B)$进行证明:\
#h(2em) #hlb[ #strong[证明]]\
$
"任取"x in U\
x in overline(A inter B)
  &<=> x in.not (A inter B) \
  &<=> x in.not A or x in.not B \
  &<=> x in overline(A) or x in overline(B) \
  &<=> x in overline(A) union overline(B)
$
#h(2em) 由于$x in U$是任意的,两边集合具有完全相同的元素,因此两集合相等,得到:
$ overline(A inter B)=overline(A) union overline(B) $
]

#h(2em) 其他若干种定律也可以通过类似的方法进行证明,这里不再赘述,留给读者自行证明.\
#h(2em) 面对集合问题我们常常可以使用Venn图来表示集合之间的逻辑关系,并使用数形结合的思想解决问题,如下是对于德摩根律的两个图形证明：

#import "@preview/cetz:0.3.4"

// 封装德摩根律分步视觉证明的子图函数
#let dm-panel(mode, caption) = cetz.canvas(length: 0.65cm, {
  import cetz.draw: *
  let d = 0.6
  let r = 1.0
  let border-col = rgb("#1e3a8a")
  let u-col = gray.darken(30%)

  // 配色方案：经典亮蓝 vs 双色半透明叠加
  let hi-blue = rgb("#93c5fd")
  let trans-a = rgb(59, 130, 246, 40%)   // 半透明蓝（代表 Ā）
  let trans-b = rgb(250, 204, 21, 50%)   // 半透明黄（代表 B̄，与蓝叠加自动变绿！）

  // ================= 1. 底层背景与集合区域涂色 =================
  if mode == "law1-lhs" {
    // 定律1 左式：overline(A ∪ B) -> 全集涂蓝，把 A ∪ B 挖白
    rect((-2.3, -1.5), (2.3, 1.5), fill: hi-blue, stroke: none, radius: 3pt)
    circle((-d, 0), radius: r, fill: white, stroke: none)
    circle((d, 0), radius: r, fill: white, stroke: none)
  } else if mode == "law1-rhs" {
    // 定律1 右式：Ā ∩ B̄ -> 全集外部为蓝+黄叠加绿，A内仅剩黄，B内仅剩蓝，A∩B为白
    rect((-2.3, -1.5), (2.3, 1.5), fill: rgb("#86efac"), stroke: none, radius: 3pt)
    circle((-d, 0), radius: r, fill: rgb("#fef08a"), stroke: none)
    circle((d, 0), radius: r, fill: rgb("#bfdbfe"), stroke: none)
    let theta = calc.acos(d / r)
    let y0 = calc.sqrt(r * r - d * d)
    merge-path(fill: white, stroke: none, {
      arc((0, y0), start: theta, stop: -theta, radius: r)
      arc((0, -y0), start: 180deg + theta, stop: 180deg - theta, radius: r)
    })
  } else if mode == "law2-lhs" {
    // 定律2 左式：overline(A ∩ B) -> 全集涂蓝，仅把中间的交集纺锤形 A ∩ B 挖白
    rect((-2.3, -1.5), (2.3, 1.5), fill: hi-blue, stroke: none, radius: 3pt)
    let theta = calc.acos(d / r)
    let y0 = calc.sqrt(r * r - d * d)
    merge-path(fill: white, stroke: none, {
      arc((0, y0), start: theta, stop: -theta, radius: r)
      arc((0, -y0), start: 180deg + theta, stop: 180deg - theta, radius: r)
    })
  } else if mode == "law2-rhs" {
    // 定律2 右式：Ā ∪ B̄ -> 只要被蓝(Ā)或黄(B̄)任意一个覆盖就算并集，唯独中间 A∩B 未被覆盖留白
    rect((-2.3, -1.5), (2.3, 1.5), fill: rgb("#86efac"), stroke: none, radius: 3pt)
    circle((-d, 0), radius: r, fill: trans-b, stroke: none)
    circle((d, 0), radius: r, fill: trans-a, stroke: none)
    let theta = calc.acos(d / r)
    let y0 = calc.sqrt(r * r - d * d)
    merge-path(fill: white, stroke: none, {
      arc((0, y0), start: theta, stop: -theta, radius: r)
      arc((0, -y0), start: 180deg + theta, stop: 180deg - theta, radius: r)
    })
  }

  // ================= 2. 顶层统一描边与文字标签 =================
  rect((-2.3, -1.5), (2.3, 1.5), fill: none, stroke: 0.9pt + u-col, radius: 3pt)
  content((1.95, 1.15), text(size: 8pt, fill: u-col)[$U$])
  circle((-d, 0), radius: r, fill: none, stroke: 1.1pt + border-col)
  circle((d, 0), radius: r, fill: none, stroke: 1.1pt + border-col)
  content((-1.05, 0), text(size: 8.5pt)[$A$])
  content((1.05, 0), text(size: 8.5pt)[$B$])

  // 3. 子图底部说明
  content((0, -2.0), text(size: 8.5pt)[#caption])
})

// ==================== 德摩根律几何直观证明对照框 ====================
#align(center)[
  #block(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: (x: 10pt, y: 12pt),
    breakable: false,
  )[
    #text(weight: "bold", size: 10pt, fill: rgb("#1e3a8a"))[德摩根律（De Morgan's Laws）的 Venn 图直观验证]
    #v(6pt)
    #grid(
      columns: (1fr, auto, 1fr),
      align: horizon + center,
      row-gutter: 14pt,
      column-gutter: 6pt,

      // 第一行：德摩根律 1
      dm-panel("law1-lhs", [左式：$overline(A union B)$（并集之外，蓝色区）]),
      text(size: 14pt, fill: rgb("#2563eb"))[$<==>$],
      dm-panel("law1-rhs", [右式：$overline(A) inter overline(B)$（黄 $overline(A)$ 与蓝 $overline(B)$ 重叠的*绿色公共区*）]),

      // 第二行：德摩根律 2
      dm-panel("law2-lhs", [左式：$overline(A inter B)$（交集之外，蓝色区）]),
      text(size: 14pt, fill: rgb("#2563eb"))[$<==>$],
      dm-panel("law2-rhs", [右式：$overline(A) union overline(B)$（除中心白区外，*所有有色区域之并*）]),
    )
  ]
]

#h(2em) TODO 例题
== 区间与邻域
#h(2em)以下默认变量 $x$ 取实数，端点 $a, b in bb(R)$,对具有两个有限端点的区间，约定 $a < b$。\
#h(2em)下面定义以下区间记号
#bluebar[
#h(2em) #strong[定义]
#align(center)[
  #table(
    columns: (1fr, 1.8fr, 2fr),
    stroke: none,          // 先清空所有默认网格线
    inset: (x: 12pt, y: 8pt),
    align: (center, left, left),

    // 1. 顶部粗线
    table.hline(stroke: 1.5pt + black),
    table.header(          // 使用 table.header 可以在跨页时自动重复表头！
      [*记号*], [*定义*], [*说明*]
    ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [$(a,b)$], [${x | a<x<b}$], [开区间,有限区间],
    [$[a,b]$], [${x | a<=x<=b}$], [闭区间,有限区间],
    [$[a,b)$\ $(a,b]$], [${x | a<=x<b}$\ ${x | a<x<=b}$], [半开半闭区间,有限区间\ 半开半闭区间,有限区间],
    [$(-infinity,a]$], [${x | x<=a}$], [无限区间],
    [$(-infinity,a)$], [${x | x<a}$], [无限区间],
    [$(a,+infinity)$], [${x | x>a}$], [无限区间],
    [$[a,+infinity)$], [${x | x>=a}$], [无限区间],
    [$(-infinity,+infinity)$], [$RR$], [无限区间,等价于实数集$RR$],
    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
]
#h(2em) #hl[注意:符号$+infinity$,$-infinity$不表示实数,而表示区间向相应方向无限延伸,因此,无穷的一端总使用圆括号.]
]
#h(2em) 以上的有限区间与无限区间统称为区间,区间是数轴上连续区域的最简表达形式.通过开区间、闭区间、半开半闭区间,我们可以严谨、简洁地描述变量的取值范围;由此可见,#hl[区间的基本特征是:若两个实数属于该区间,则它们之间的每一个实数也都属于该区间.例如$(0,2)$是区间而$(0,1)union(1,2)$不是区间,因为它缺少位于其中两点之间的实数1.]\

#h(2em) 下面介绍邻域及其相关概念。\
#bluebar[
  #strong[定义]\

  设 $a in bb(R)$，$delta > 0$。
  以点 $a$ 为中心、半径为 $delta$ 的开区间，
  称为点 $a$ 的 $delta$ 邻域，记作 $U(a; delta)$:

  $ U(a; delta)
    = {x in bb(R) | abs(x-a) < delta}
    = (a-delta, a+delta) $
]

#h(2em) 在此基础上，约定以下记号。

#bluebar[
  #strong[定义]
  #strong[去心邻域与单侧邻域]

  从邻域中去掉中心点 $a$，得到点 $a$ 的
  *去心（空心）$delta$ 邻域*:

  $ U^(circle.small)(a; delta)
    := {x in bb(R) | 0 < abs(x-a) < delta}
    = (a-delta, a) union (a, a+delta) $

  点 $a$ 的 *$delta$ 右邻域*:

  $ U_(+)(a; delta) = [a, a+delta) $

  点 $a$ 的 *$delta$ 左邻域*:

  $ U_(-)(a; delta) = (a-delta, a] $

  从上述单侧邻域中去掉点 $a$，分别得到：

  *点 $a$ 的去心 $delta$ 右邻域*

  $ U_(+)^(circle.small)(a; delta) = (a, a+delta) $

  *点 $a$ 的去心 $delta$ 左邻域*

  $ U_(-)^(circle.small)(a; delta) = (a-delta, a) $
]
#h(2em) 注意:去心邻域 $U^(circle.small)(a; delta)$不是区间，因为它缺少中心点$a$;但去心左邻域和去心右邻域分别都是开区间.邻域的定义旨在用数学语言精确刻画一个点“周围”的范围。面对区间相关问题,我们常常可以将其画在数轴上表示,如下图所示:

#import "@preview/cetz:0.3.4"

// 封装一个通用的邻域数轴绘制函数，保持 6 张图风格 100% 统一
#let draw-nbhd(
  title,
  left-active: true,   // 左半段 (a-δ, a) 是否高亮
  right-active: true,  // 右半段 (a, a+δ) 是否高亮
  left-closed: false,  // 左端点 a-δ 是否实心
  center-State: "closed", // 中心点 a 状态: "closed"(实心), "open"(空心), "tick"(普通刻度)
  right-closed: false, // 右端点 a+δ 是否实心
) = cetz.canvas(length: 0.72cm, {
  import cetz.draw: *
  let blue-main = rgb("#2563eb")
  let red-sub = rgb("#dc2626")
  let gray-axis = gray.darken(30%)

  // 1. 底层实数轴
  line((-3.2, 0), (3.2, 0), mark: (end: ">"), stroke: 0.8pt + gray-axis)
  content((3.5, 0), text(size: 9pt)[$x$])

  // 2. 绘制高亮区间段与顶部半径 δ 标注
  if left-active {
    line((-2.0, 0), (0, 0), stroke: 2.6pt + blue-main)
    line((-2.0, 0.35), (0, 0.35), mark: (start: ">", end: ">"), stroke: 0.6pt + red-sub)
    content((-1.0, 0.68), text(fill: red-sub, size: 8pt)[$delta$])
  }
  if right-active {
    line((0, 0), (2.0, 0), stroke: 2.6pt + blue-main)
    line((0, 0.35), (2.0, 0.35), mark: (start: ">", end: ">"), stroke: 0.6pt + red-sub)
    content((1.0, 0.68), text(fill: red-sub, size: 8pt)[$delta$])
  }

  // 3. 绘制左端点 a - δ
  if left-active {
    circle((-2.0, 0), radius: 0.11, fill: if left-closed { blue-main } else { white }, stroke: 1.4pt + blue-main)
  } else {
    line((-2.0, -0.1), (-2.0, 0.1), stroke: 0.8pt + gray-axis)
  }

  // 4. 绘制右端点 a + δ
  if right-active {
    circle((2.0, 0), radius: 0.11, fill: if right-closed { blue-main } else { white }, stroke: 1.4pt + blue-main)
  } else {
    line((2.0, -0.1), (2.0, 0.1), stroke: 0.8pt + gray-axis)
  }

  // 5. 绘制中心点 a（实心 = 包含 a；空心 = 去心挖掉 a）
  if center-State == "closed" {
    circle((0, 0), radius: 0.11, fill: blue-main, stroke: 1.4pt + blue-main)
  } else if center-State == "open" {
    circle((0, 0), radius: 0.11, fill: white, stroke: 1.4pt + blue-main)
  }

  // 6. 坐标标签与底部标题
  content((-2.0, -0.48), text(size: 8.5pt)[$a - delta$])
  content((0, -0.48), text(size: 8.5pt)[$a$])
  content((2.0, -0.48), text(size: 8.5pt)[$a + delta$])
  content((0, -1.15), text(size: 9pt, fill: black)[#title])
})

// ==================== 6 种邻域全景 2×3 矩阵排版 ====================
#align(center)[
  #block(
    width: 100%,
    fill: rgb("#f8fafc"),
    stroke: 0.6pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: (x: 8pt, y: 14pt),
    breakable: false, // 保证整张图谱不被分页切断
  )[
    #grid(
      columns: (1fr, 1fr),
      row-gutter: 18pt,
      column-gutter: 10pt,

      // 第 1 行：标准邻域 vs 去心邻域
      draw-nbhd(
        [1. 邻域 $U(a; delta) = (a - delta, a + delta)$],
        left-active: true, right-active: true, center-State: "closed"
      ),
      draw-nbhd(
        [2. 去心邻域 $U^compose (a; delta) = (a - delta, a) union (a, a + delta)$],
        left-active: true, right-active: true, center-State: "open"
      ),

      // 第 2 行：左邻域 vs 右邻域（含中心点 a，故中心点为实心）
      draw-nbhd(
        [3. 左邻域 $U_(-)(a; delta) = (a - delta, a]$],
        left-active: true, right-active: false, center-State: "closed"
      ),
      draw-nbhd(
        [4. 右邻域 $U_(+)(a; delta) = [a, a + delta)$],
        left-active: false, right-active: true, center-State: "closed"
      ),

      // 第 3 行：去心左邻域 vs 去心右邻域（挖掉中心点 a，故中心点为空心）
      draw-nbhd(
        [5. 去心左邻域 $U_(-)^compose (a; delta) = (a - delta, a)$],
        left-active: true, right-active: false, center-State: "open"
      ),
      draw-nbhd(
        [6. 去心右邻域 $U_(+)^compose (a; delta) = (a, a + delta)$],
        left-active: false, right-active: true, center-State: "open"
      ),
    )
  ]
]
== 本节小结与练习
本组练习沿用正文中的数集、集合运算与邻域记号，
默认使用高中阶段的实数四则运算。
自然数集 $NN$ 包含 $0$；
补集相对于各题指定的全集而言；
左右邻域均包含中心点，去心邻域不包含中心点。

说明：满足一个命题的条件、却不满足其结论的具体例子，
称为该命题的一个*反例*。
要说明一个命题并非总是成立，给出一个反例即可。

+ *数集辨认。*
  已知 $alpha$ 是一个无理数。
  判断下列各数分别属于
  $NN$、$ZZ$、$QQ$、$RR$、$RR without QQ$
  中的哪些集合。一个数可以属于多个集合。

  $ -3, quad 0, quad 2/5, quad sqrt(9), quad alpha $

+ *运用不等式的基本性质。*
  设以下字母均表示实数。
  证明下列结论，并说明使用了正文中的哪些性质。

  (1) 若 $a<b$ 且 $c<d$，则 $a+c<b+d$。

  (2) 若 $a<b$ 且 $c<0$，则 $c(a-1)>c(b-1)$。

+ *辨析适用条件。*
  有人认为：只要 $a<b$，就一定有 $a c<b c$。
  其中 $a,b,c$ 均为实数。

  (1) 在 $a<b$ 的条件下，分别讨论
  $c>0$、$c=0$、$c<0$ 时，
  $a c$ 与 $b c$ 的大小关系。

  (2) 给出一组具体的实数 $a,b,c$，
  使 $a<b$ 成立，但 $a c<b c$ 不成立。

+ *有限集合的运算。*
  设全集及两个集合分别为

  $ U={0,1,2,3,4,5,6}, quad
    A={0,2,4,6}, quad B={1,2,3,4}. $

  求下列集合，并用列举法表示结果。

  (1) $A inter B$。

  (2) $A union B$。

  (3) $overline(A)$。

  (4) $A without B$。

  (5) $B without A$。

+ *区间的集合运算。*
  设全集为 $RR$，且

  $ A=(-2,3], quad B=[1,5). $

  用区间或区间的并表示下列集合，
  并在数轴上核对各端点是否保留。

  (1) $A inter B$。

  (2) $A union B$。

  (3) $A without B$。

  (4) $B without A$。

  (5) $overline(A)$。

+ *从定义出发证明集合恒等式。*
  设 $A,B,C subset.eq U$。
  用元素法证明下列等式。

  (1) $A inter (A union B)=A$。

  (2) $A without (B union C)
       =(A without B) inter (A without C)$。

  提示：任取一个元素，说明它属于等式左边的集合，
  当且仅当它属于等式右边的集合。

+ *用反例辨析集合关系。*
  下列说法是否对任意集合都成立？
  若成立，请证明；若不成立，请用具体的有限集合给出反例。

  (1) $A without B=B without A$。

  (2) 若 $A union B=A union C$，则 $B=C$。

+ *把邻域写成区间。*
  用区间或区间的并表示下列六个集合，
  并指出哪些包含中心点 $1$。

  (1) $U(1;2)$。

  (2) $U^(circle.small)(1;2)$。

  (3) $U_(-)(1;2)$。

  (4) $U_(+)(1;2)$。

  (5) $U_(-)^(circle.small)(1;2)$。

  (6) $U_(+)^(circle.small)(1;2)$。

+ *单侧邻域之间的关系。*
  设 $a in RR$，$delta>0$。
  求下列集合，并依据定义说明理由。

  (1) $U_(-)(a;delta) union U_(+)(a;delta)$。

  (2) $U_(-)(a;delta) inter U_(+)(a;delta)$。

  (3) $U_(-)^(circle.small)(a;delta)
       union U_(+)^(circle.small)(a;delta)$。

  (4) $U_(-)^(circle.small)(a;delta)
       inter U_(+)^(circle.small)(a;delta)$。

+ *选择邻域的半径（提高）。*
  分别求出满足下列条件的所有 $delta>0$。
  注意判断所得半径范围的端点是否可以取到。

  (1) $U(1;delta) subset.eq (-1,4)$。

  (2) $U_(+)(1;delta) subset.eq [1,4)$。

  提示：先把邻域写成区间，再比较端点。

= 数学逻辑与基本语言
== 命题与逻辑联结词
=== 命题与真假命题 <sec:211>
#h(2em) 陈述句在现实生活中无处不在,比如:雪是白色的、李白是明朝人、绝缘体是可导电的物质、提出相对论的人是爱因斯坦...不难看出,有些陈述句一眼看上去就是错误的,比如李白是明朝人,与我们已知的事实"李白是唐朝人"相矛盾,这些有真有假的陈述句帮助我们表达信息,由此我们提出“命题”的定义:\
#bluebar[
  #strong[定义]
  命题(proposition)，在逻辑学、哲学、语言学中，是一个#hl[陈述句]所表达的判断，具有真值，即不是真的就是假的
]
#h(2em) 可见,若一个句子要成为一个命题,要满足如下2个条件:#hl[1:句子是陈述句2:在给定语境下,表达具有确定真值的判断]\
#h(2em) 例如,"$2>0$"是一个陈述句,而且可以判断真假，它是一个命题,但是"$x>0$"虽然是一个陈述句,但是由于x变量尚未赋值,也没有受到量词约束,我们无法判断其真假,我们只能称它为含待定变量的条件(开语句),而不是一个严格的命题.
\
#h(2em) 在开头的若干命题中,其内容有真的,有假的,自然的,我们提出真、假命题地定义:
#bluebar[
  #strong[定义]
  #hl[其含义判断为真]的命题叫做真命题;#hl[其含义判断为假]的命题叫做假命题
]
#h(2em) 例如雪是白色的、提出相对论的人是爱因斯坦是真命题;李白是明朝人、绝缘体是可导电的物质是假命题
=== 逻辑联结词
#h(2em) 数之间有加减乘除运算;集合之间有交集、并集、补集、差集计算符号,在命题中,我们也有类似的符号,这类符号叫做逻辑运算符.逻辑运算符的数量很多NOT,AND,NAND,OR等等都是逻辑运算符;#hl[在形式逻辑中，同一个符号，从语句构成的角度看是逻辑联结词，从真值计算的角度看体现为逻辑运算符];下面列举三个常见的逻辑运算符:
#bluebar[
  #strong[定义]
  #align(center)[
  #table(
    columns: (1fr, 2.1fr, 4.5fr,2fr),
    stroke: none,          // 先清空所有默认网格线
    inset: (x: 10pt, y: 8pt),
    align: (center, left, left),

    // 1. 顶部粗线
    table.hline(stroke: 1.5pt + black),
    table.header(          // 使用 table.header 可以在跨页时自动重复表头！
      [*逻辑运算符*], [*名称*], [*特征/定义*], [*应用*]
    ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [$not$], [否定-逻辑非(NOT)], [$not p$的真值与$p$相反:$p$真时它假,$p$假时它真],[构造反证法\ 求命题的否定],
    [$and$], [合取-逻辑与(AND)], [当且仅当两者都为真时为真],[联立不等式组\ 定义域取交集],
    [$or$], [析取-逻辑或(OR)], [当且仅当至少一个为真时为真],[定义域合并],

    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
]
] 
#h(2em) 需要特别注意的是,逻辑或$or$作为一种二元运算符,允许两元即两个命题同时成立,这似乎很难理解,让我们来看两个例子:\
#h(2em) 若两数乘积为0,即$a b=0$那么就可以推导出$a=0 or b=0$,注意,#hl[如果$a=b=0$,依然成立!]我们再来看一个例子:还记得并集的定义吗?$A union B := {x | x in A or x in B}$如果$A={1,2}$,$B={2,3}$,注意到数字2同时属于集合$A$与$B$,因为运算符$or$允许两个命题都成立,所以数字2自然是A,B的并集{1,2,3}中的元素;#hl[其实,真正必须二选一的逻辑运算符是异或($xor$,排他或)]\
#h(2em) 前面介绍的否定、合取与析取，使我们能够表达“某个命题不成立”“两个命题同时成立”或“至少有一个命题成立”。在数学中，我们还经常使用“若……则……”和“……当且仅当……”这样的表述，用来组织条件与结论。与这两种表述对应的逻辑联结词，分别是蕴含与等价。它们同样是二元逻辑联结词。下面介绍它们的含义，并进一步讨论充分条件、必要条件与充要条件
== 蕴含、等价与条件关系
=== 蕴含
#h(2em) 数学中的许多命题具有“若条件成立，则结论成立”的形式。例如，在实数范围内，“若 $x > 2$，则 $x > 0$”。这里，$x > 2$ 是条件，$x > 0$ 是结论。为了准确理解这类表述，我们先介绍蕴含联结词
#bluebar[
  #strong[定义]\
  #h(2em) 实质蕴涵或蕴涵算子是一种#hl[二元的真值泛函的逻辑运算符],它有着如下形式:\
  #h(2em) #hl[若A,则B.]\
  #h(2em) 在这种形式的陈述中,第一项这里的A,叫做#hl[前件(前提)];第二项这里的B,叫做#hl[后件]\
  #h(2em) 算子使用符号“$->$”来符号化，其语义仅为“如果$A$为真，那么$B$亦为真”即：$A->B$
]
#h(2em) 不知读者是否观察到其与推出符号$==>$很相似,我们常常会混用,但是二者有本质差别,实质蕴含符号常常被用来连接,构造新的复合命题,下面给出一个例子:
#mybox[
  $ "考虑命题P:" 1 + 1 = 3\ "考虑命题Q:太阳从西边出来" $
  #h(2em) 接下来使用蕴涵算子构造复合命题:
  $ P->Q ":" (1 + 1 = 3)->("太阳从西边出来") $
  #h(2em) 让我们来判断这个命题的真假,蕴涵算子的真值表如下:
  #align(center)[
  #table(
    columns: (auto, auto, auto),
    align: center + horizon,
    inset: (x: 10pt, y: 7pt),
    stroke: 0.6pt + rgb("#9aa5b1"),
    fill: (x, y) => if y == 0 {
      rgb("#e6eaee") // 表头浅灰底色
    } else if calc.odd(y) {
      white          // 奇数行白色
    } else {
      rgb("#f6f8fa") // 偶数行微灰斑马纹
    },

    // 表头
    [$A$], [$B$], [*$A -> B$（符合了“如果 $A$ 为真，那么 $B$ 必为真”）*],

    // 数据行
    [F], [F], [T],
    [F], [T], [T],
    [T], [F], [F],
    [T], [T], [T],
  )
  复合命题$P->Q$中,前件$P$为假,命题$P->Q$为真;这是完全合理的!
  ]
  #h(2em) #hl[如果我们换成推出符号$==>$呢?]
  $ (1 + 1 = 3)==>("太阳从西边出来") $
  #align(center)[因为 $1+1=3$，所以我们能推理出太阳从西边出来?!?这是荒谬的]
] 
=== 条件关系
#h(2em) 前面介绍了蕴含联结词及其真值规则。接下来，我们进一步讨论数学命题中条件与结论的关系：在给定的讨论范围内，一个条件成立，是否足以保证另一个条件成立？反过来，后一个条件成立时，前一个条件是否必不可少？ 这就引出了充分条件与必要条件的概念,下面我们来看一个例子：\
#h(2em) 对任意整数 $n$，若$n$ 是4的倍数，则 $n$ 是偶数。因此，#hl[“是4的倍数”足以保证“是偶数”，我们称前者为后者的充分条件。]
从另一个角度看，一个整数要成为4的倍数，就必须是偶数，因此，#hl[“是偶数”是“是4的倍数”的必要条件]\
#h(2em) 下面对充分条件，必要条件作出如下定义:
#bluebar[
  #strong[定义]\
  #h(2em) 在逻辑学中:当命题“若P则Q”为真时,P称为Q的充分条件,Q称为P的必要条件
]
#h(2em) 充分条件强调#hl[“具备它就够了”]，但不表示只有具备它才能得到结论。例如，6是偶数，却不是4的倍数。\
#h(2em) 必要条件强调#hl[“缺少它就不行”]，但不表示具备它就一定能得到结论。例如，一个整数不是偶数，就不可能是4的倍数；但仅仅知道它是偶数，还不能保证它是4的倍数\
\
#h(2em) #hl[注：在数理逻辑文献中，也常用实质蕴含命题 $P -> Q$ 成立（为真）来定义 $P$ 是 $Q$ 的充分条件；而在数学分析中，我们统一用推出符号 $P ==> Q$ 来表示这一条件关系]
=== 等价与充要条件
#h(2em) 上面的条件关系是单向的。如果两个条件能够相互保证，即 $P$成立总能保证 $Q$成立，而 $Q$ 成立也总能保证 $P$ 成立，那么它们之间又是什么关系？这就引出了等价与充要条件\
#bluebar[
  #strong[定义]\
  #h(2em) 对于命题P,Q;其复合命题"P当且仅当Q"计做:
  $ P<->Q $
  #h(2em) #hl[其中$<->$为等价联结词],此二元真值函数运算符的真值表如下:
  #align(center)[
    #table(
      columns: (auto, auto, auto),
      align: center + horizon,
      inset: (x: 10pt, y: 7pt),
      stroke: 0.6pt + rgb("#9aa5b1"),
      fill: (x, y) => if y == 0 {
        rgb("#e6eaee") // 表头浅灰底色
      } else if calc.odd(y) {
        white          // 奇数行白色
      } else {
        rgb("#f6f8fa") // 偶数行微灰斑马纹
      },

      // 表头
      [$P$], [$Q$], [*$P <-> Q$（当且仅当 $P$ 与 $Q$ 真值相同时为真）*],

      // 数据行
      [F], [F], [T],
      [F], [T], [F],
      [T], [F], [F],
      [T], [T], [T],
  )
]
]
#h(2em) 需要特别注意的是如下关系:
#align(center)[
  $P<->Q$与$(P->Q)and(Q->P)$具有相同的真值
]
#h(2em) 由以上的命题我们可以看出: P当且仅当Q由2个部分组成:“若$P$，则 $Q$”与“若 $Q$，则 $P$”\
#h(2em) 上面的讨论建立在逻辑学上,如果我们把这种思想应用于条件关系呢?还记得上面的定义吗？"在逻辑学中:当命题“若P则Q”为真时,P称为Q的充分条件,Q称为P的必要条件",这就自然的引出了充要条件的概念。
#bluebar[
  #strong[定义]\
  #h(2em) 对于命题$P$,$Q$:\
  #h(2em) 当命题“若$P$则$Q$”与“若$Q$则$P$”皆为真时，P是Q的充分必要条件，同时，$Q$也是$P$的充分必要条件,记做:
  $ P <=> Q $
  #h(2em) 此时，也称条件$P$与条件$Q$等价
] 
#h(2em) 因此，下列说法表达相同的条件关系：\
#align(center)[
  $P$是$Q$的充要条件($P<=>Q$)\
  复合命题“$P$ 当且仅当 $Q$”为真（$v(P <-> Q)=T$）\
  $P$与$Q$等价
]
== 量词、变量范围与命题的否定
#h(2em) 前面我们介绍了命题之间的逻辑运算与条件关系。然而，数学中的许多表述还含有变量，例如"$x > 0$"。仅写出这个条件，并没有说明它对哪些对象成立，也没有说明我们要求所有对象都满足它，还是只要求至少有一个对象满足它。为了准确表达这些含义，需要进一步明确变量的取值范围，并引入量词.
=== 变量范围与含变量的条件
#h(2em) 变量的取值范围说明我们讨论哪些对象，但指定范围并不等于指定具体取值。例如，即使约定$x in RR$，仍不能据此确定“$x>0$”的真假，因为实数范围内既有正数，也有零和负数. \
#h(2em) 现在回顾我们在 @sec:211 中说过的一句话:但是"$x>0$"虽然是一个陈述句,但是由于x变量尚未赋值,也没有受到量词约束,我们无法判断其真假,我们只能称它为含待定变量的条件(开语句),而不是一个严格的命题.\
#h(2em) 给$x$不同的值，可能得到不同真值。可以引入一个方便的记法：一元谓词\
#bluebar[
  #strong[定义]\
  #h(2em) 设变量$x$取值范围为$D$。用$P(x)$表示关于$x$的一个条件；对每个$a in D$，代入$x=a$ 后，$P(x)$都是具有确定真值的命题。这样的条件称为关于$x$的一元谓词。
]
#h(2em) 用$P(x)$表示一个含变量$x$的条件。例如，$P(x)$ 可以表示“$x > 0$”。当给 $x$ 指定取值后，就得到一个可以判断真假的命题\
#h(2em) 如果不指定$x$的具体数值，而要表达“范围内所有对象都满足某个条件”或“至少有一个对象满足某个条件”，应该怎样写？
=== 全称量词与存在量词
#h(2em) 为了回答上个小节的问题,我们引入全称量词与存在量词的概念
#bluebar[
  #strong[定义]\
  #table(
    columns: (1fr, 2fr, 2.5fr),
    stroke: none,          // 先清空所有默认网格线
    inset: (x: 12pt, y: 8pt),
    align: (center, left, left),

    // 1. 顶部粗线
    table.hline(stroke: 1.5pt + black),
    table.header(          // 使用 table.header 可以在跨页时自动重复表头！
      [*量词*], [*表述与记号*], [*命题为真的条件*]
    ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [$forall$], [对所有$x in D$命题$P(x)$成立\ $forall x in D,P(x)$], [$D$中每个元素都满足该条件],
    [$exists$], [存在$x in D$使命题$P(x)$成立\ $exists x in D,P(x)$], [$D$中至少有一个元素满足该条件],
    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
]
#hl[#h(2em) 需要注意的是:$forall x in D,P(x)$;$exists x in D,P(x)$都是命题]\
#h(2em) 下面给出几个例子:\
#mybox[
  $
    v(forall x in RR, x^2 >= 0) &= "T", \
    v(exists x in RR, x^2 = 2) &= "T", \
    v(exists x in ZZ, x^2 = 2) &= "F". 
  $
]
#h(2em) 看了上面三个例子,读者应该理解了两个量词的使用,后两个命题也正好说明变量范围会影响命题的真假\
#h(2em) 需要辨析的是:“任意”要求对#hl[每个对象都成立]，不能只验证几个例子。“存在”表示至少一个，#hl[可以有多个]。#hl[特殊的,“存在且唯一”表示恰好一个，常记作$exists!$,例如$v(exists! x in RR, x^2 = 0) &= "T"$;$v(exists! x in RR, x^2 = 2) &= "F"$]
=== 多重量词的顺序与变量依赖
#h(2em) 请读者关注下面两个命题,他们两个具有相同的真值吗?:\
$ forall x in RR,exists y in RR,y>x $
$ exists y in RR,forall x in RR,y>x $
#h(2em) 乍看上去,似乎是等价的,如果我们把它们翻译成自然语言呢?\
#align(center)[
  对于任意的$x in RR$,存在$y in RR$满足$y>x$\
  存在$y in RR$,使得对于任意的$x in RR$,满足$y>x$
]
#h(2em) 看出区别了吗?#hl[第一个显然为真命题,第二个只要取$x=y+1$就不满足$y>x$];由此可见,量词的先后顺序决定了命题的要求。在“对每个$x$,存在$y$”中,$y$可以根据$x$来选取;在“存在$y$,对每个$x$”中,则要求同一个$y$ 对所有$x$ 都适用（这正是后面学习逐点连续与一致连续的核心区别）.\
=== 含量词命题的否定
#h(2em) 对命题取否定，就是断言原命题不成立。下面讨论如何把含量词命题的否定写成明确的数学表述。\
#h(2em) 对于这个问题,我们不一上来就由公式进行定义,我们先来一个自然语言的例子吧!
#mybox[
  #h(2em) 自然语言:
  #align(center)[方程$x^2+1=0$没有实数解]
  #h(2em) 尝试用包含“有”这个字的句子否定它:
  #align(center)[方程$x^2+1=0$至少有一个实数解]
  \
  \
  \
  #h(2em) 如果我们使用全称与存在量词写着两句话呢?:\
  $ forall x in RR,x^2+1!=0 $
  $ exists x in RR,x^2+1=0 $
]
#h(2em) 看出什么规律了吗？我们在对命题进行否定时把$forall$替换为了$exists$,并且把$x^2+1!=0$否定为了$x^2+1=0$;全称命题不成立，意味着讨论范围内至少有一个对象不满足所述条件；存在命题不成立，意味着讨论范围内没有任何对象满足所述条件，也就是每个对象都不满足该条件。就此,我们对命题的否定的规则作出以下归纳:
#bluebar( stroke: (left: 3.5pt + rgb("#f2f838")) )[
  $
    not (forall x in D, P(x)) &<==> exists x in D, not P(x) \
    not (exists x in D, P(x)) &<==> forall x in D, not P(x)
  $
]
#h(2em) #hl[取否定时，变量的取值范围保持不变，全称量词与存在量词互换，并对量词所作用的整个条件取否定]\
#h(2em) 下面给出几个复杂的例子,为后面极限定义等内容做准备:
#mybox[
  #h(2em) 原自然语言命题: #align(center)[对每一个实数，都存在一个比它大的实数]
  #h(2em) 其自然语言否定命题为: #align(center)[存在一个实数，使所有实数都不大于它]
  #h(2em) 翻译成符号化命题为: #align(center)[$not(forall x in RR,exists y in RR,y>x)<==>exists x in RR,forall y in RR,y<=x$]
]
#h(2em) #hl[需要特别注意的是:逐层取否定时，每个量词都要改变，但量词的先后顺序保持不变]
#mybox[
  原自然语言命题：
  #align(center)[
    对集合 $D$ 中任意两个实数，若前者小于后者，则前者的函数值小于后者的函数值（即 $f$ 在 $D$ 上严格递增）
  ]

  其自然语言否定命题为：
  #align(center)[
    存在集合 $D$ 中的两个实数，满足前者小于后者，*且*前者的函数值大于或等于后者的函数值
  ]

  将上述否定过程翻译为符号表达式：
  $
    not (forall x_1, x_2 in D, (x_1 < x_2 -> f(x_1) < f(x_2)))
    &<==> exists x_1, x_2 in D, not (x_1 < x_2 -> f(x_1) < f(x_2)) \
    &<==> exists x_1, x_2 in D, (x_1 < x_2 and f(x_1) >= f(x_2))
  $
]
#h(2em) #hl[需要特别注意的是:这里用到了蕴含命题的否定等价式 $not (P arrow.r Q) arrow.l.r.double P and not Q$。
要证明 $f$ 在 $D$ 上不是严格递增的，只需证明存在 $x_1, x_2 in D$，使 $x_1 < x_2$ 且 $f(x_1) >= f(x_2)$。
给出这样一对具体的数，就构成了反例。]
== 数学陈述与常用证明方法
#h(2em) 前面介绍了如何准确表达数学命题。本节进一步讨论：一个数学陈述在理论中起什么作用？要证明它，需要完成哪些任务？我们将从命题的结构出发，介绍几种常用的证明方法。
=== 数学陈述的常见形式
#h(2em) *数学陈述（Mathematical Statement）*是指在数学中具有明确真假值的断言或命题，要求严谨且无歧义，不同于日常语言中的模糊表达;下面简要说明几个名称，重点交代它们的作用

#table(
  columns: (4fr, 11fr),
  stroke: none,          // 先清空所有默认网格线
  inset: (x: 12pt, y: 8pt),
  align: (center, left, left),

  // 1. 顶部粗线
  table.hline(stroke: 1.5pt + black),
  table.header(          // 使用 table.header 可以在跨页时自动重复表头！
    [*名称*], [*含义与作用*]
  ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [定义], [指对某个概念（词语、短语或一组符号）进行的简要并完整的陈述，透过列出一个事件或者一个物件的基本属性，来描述、解释、说明、规范一个词语、一个概念、一个事物的意义],
    [公理], [公理是没有经过证明，但被当作不证自明的一个命题],
    [定理,命题], [是经过受逻辑限制的证明为真的陈述],
    [引理], [又称辅助定理，简称辅理是数学中为了取得某个更好的结论而作为步骤的已证明命题，其意义并不在于自身已完成证明，而在于其为了达成最终目的而作出贡献],
    [推论], [使用理智从某些前提（已知）导出结论],
    [猜想], [猜想是在根据不完全信息下的结论及命题，是不知其真假的数学叙述，它可能为真，暂时未被证明或反证],

    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
#hl[ #h(2em) 需要特别注意的是:引理,推论也需要进行证明;公理的地位来自所采用的理论，不能只因为“这句话看起来一定对”认定某句话是公理 ]\
#h(2em) 下面给出一些例子:\
#mybox[
  *定义(Definition)*
  #align(center)[#hl[*质数*]又称素数,指在大于1的自然数中,除了1和该数自身外,无法被其他自然数整除的数]

  *公理(Axiom)*
  #align(center)[#hl[皮亚诺公理]]
  皮亚诺的这五条公理用非形式化方法叙述如下:
  + $0$ 是自然数；
  + 每一个确定的自然数 $a$，都有一个确定的后继数 $a'$，$a'$ 也是自然数；
  + 对于每个自然数 $b$、$c$，$b = c$ 当且仅当 $b$ 的后继数 $=$ $c$ 的后继数；
  + $0$ 不是任何自然数的后继数；
  + 任意关于自然数的命题，如果证明：它对自然数 $0$ 是真的，且假定它对自然数 $a$ 为真时，可以证明对 $a'$ 也真。那么，命题对所有自然数都真。

  *定理、命题(Theorem, Proposition)*
  #align(center)[#hl[勾股定理、算术基本定理、拉格朗日中值定理]]
  #align(center)[#hl[$sqrt(2)$是无理数]]

  *引理(Lemma)*
  #align(center)[#hl[欧几里得引理（若质数 $p$ 整除 $a b$，则 $p$ 整除 $a$ 或 $p$ 整除 $b$）]]
  #align(center)[它是证明“算术基本定理（唯一分解定理）”的关键垫脚石]

  *推论(Corollary)*
  #align(center)[三角形内角和为$180^(circle.small)==>$ #hl[直角三角形的两个锐角互余] ]

  *猜想(Conjecture)*
  #align(center)[#hl[哥德巴赫猜想：任一大于 2 的偶数都可以写成两个质数之和]]
]
=== 从命题结构确定证明任务 <sec:242>
#h(2em) 在开始证明之前，应先读懂题意，辨认三个要素：讨论范围、已知条件和待证结论。\
#h(2em) #hl[讨论范围]:我们讨论什么对象？变量允许取哪些值？例如，变量是整数还是实数，集合是否属于某个共同的全集。\
#h(2em) #hl[已知条件]:题目对这些对象给出了哪些假设或限制？证明时应充分利用这些条件.\
#h(2em) #hl[讨论范围]:我们最终需要证明什么？必须明确结论的具体要求，避免遗漏或改变证明目标.\
#h(2em) 下面我们给出一个例子:
#mybox[
  *EXAMPLE:*\
  #h(2em) 考虑命题:
  #align(center)[若整数$n$为奇数,则$n^2$为奇数]

  #h(2em) 这里,讨论范围是:
  #align(center)[$n in ZZ$]
  #h(2em) 已知条件是:
  #align(center)[$n$为奇数]
  #h(2em) 待证结论是:
  #align(center)[$n^2$为奇数]
]
#h(2em)因此，我们需要对任意满足条件的整数$n$，从它为奇数这一假设出发，证明它的平方也是奇数。 #hl[仅验证几个奇数的平方，不能完成这个证明]; #hl[这三个要素不一定在题目中分别写出]。例如，“对任意整数 $n$，$n^2 + n$ 都是偶数”没有额外的假设；任取 $n in ZZ$ 后，只需根据它是整数这一条件，证明 $n^2 + n$ 为偶数。\
#h(2em) 接下来我们来看几个证明题:
#mybox[
  *EXAMPLEs:*\
  #align(center)[1:证明对所有整数$n in ZZ$,$n^2 + n$都是偶数]
  #align(center)[2:证明存在正整数$n$,使得$n^2 + n + 41$是合数]
  #align(center)[3:证明若函数$f(x)$在点$x_0$处可导,则$f(x)$在点$x_0$处连续]
  #align(center)[4:证明整数$n$是奇数,当且仅当$n^2$是奇数]
  #align(center)[5:证明对任意整数 $a$ 和正整数 $b$，存在唯一的整数 $q, r$，使得 $a = b q + r$ 且 $0 <= r < b$]
  #align(center)[6:证明对任意集合 $A,B$,有$(A union B)^c=A^c inter B^c$]
]

#h(2em) 我们不妨对以上的几个证明题作出一些证明形式上的总结,如下:
#table(
  columns: (5fr, 11fr),
  stroke: none,          // 先清空所有默认网格线
  inset: (x: 12pt, y: 8pt),
  align: (center, left, left),

  // 1. 顶部粗线
  table.hline(stroke: 1.5pt + black),
  table.header(          // 使用 table.header 可以在跨页时自动重复表头！
    [*要证明的内容*], [*需要完成的任务*]
  ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [对所有$x in D,P(x)$成立], [任取$x in D$,在不附加特殊限制的情况下证明$P(x)$为真],
    [存在$x in D,$使$P(x)$成立], [构造一个满足条件的对象，或用其他论证证明其存在],
    [若$P$则$Q$], [在给定范围内，假设$P$成立,证明$Q$],
    [$P$当且仅当$Q$], [分别证明两个方向的蕴含],
    [存在且唯一], [证明存在，再证明任意两个满足条件的对象必相等],
    [$A = B$], [分别证明$A subset.eq B$与$B subset.eq A$],

    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
#h(2em) 命题的结构决定了证明需要完成的任务。例如，全称命题要求论证适用于讨论范围内的每个对象，存在命题要求证明满足条件的对象确实存在。#hl[但明确任务之后，我们还需要选择合适的论证方法。下面介绍直接证明与分类讨论。]
=== 直接证明
#h(2em) 在对证明题进行讨论范围，已知条件，待证结论的分析之后，需要开展证明;读者有没有想过，什么是数学证明，下面对数学证明作出解释
#bluebar[
  #h(2em) 在数学上，*数学证明（mathematical proof）*是在一个特定的公理系统中，根据一定的规则或标准，由公理和定理推导出某些命题的过程。比起证据，数学证明一般依靠演绎推理，而不是依靠自然归纳和经验性的理据。
]
#h(2em) 读者如果上网搜索证明,可能会看到形式化证明和非形式化证明两种概念,#hl[我们讨论的都是非形式化的证明],其具有如下的特点\
#hl[
#h(2em) 1:在语言表达上使用自然语言与数学符号进行证明\
#h(2em) 2:在推导细度上允许省略"显而易见"的步骤(e.g.加法交换律,容易理解的线型变形)\
#h(2em) 3:在验证方式上依赖人类的评价\
#h(2em) 4:在可读性上有显著优势
]\
因而被人们广泛应用\
#h(2em) 不过，形式化证明通常只用于数学基础研究或计算机自动定理证明领域；由于其纯粹的符号语言形式（如一阶逻辑）、零省略的推导步骤、依赖计算机程序进行语义检查以及极低的可读性等‘反人类’特性，在日常数学学习中并不常被大众提及,这让我忍不住给读者来一段对于同一命题,使用非形式化证明与形式化证明两种方式的对比：
#mybox[
// 命题
*命题*：设 $A, B, C$ 为任意集合。若 $A subset.eq B$ 且 $B subset.eq C$，则 $A subset.eq C$。

// 1. 非形式化证明
*非形式化证明*：

任取元素 $x in A$。因为 $A subset.eq B$，由子集的定义可知 $x in B$；又因为 $B subset.eq C$，同理可得 $x in C$。由于 $x$ 是 $A$ 中的任意元素，故 $A subset.eq C$。 $square$

// 2. 一阶逻辑形式化证明（自然演绎系统）
*一阶逻辑证明*：

将子集定义 $X subset.eq Y$ 展开为一阶逻辑公式 $forall x (x in X -> x in Y)$。
- 前提：$forall x (x in A -> x in B)$，$forall x (x in B -> x in C)$
- 目标：$forall x (x in A -> x in C)$

#table(
  columns: (auto, 1fr, auto),
  stroke: none,
  align: (right, left, left),
  inset: (x: 8pt, y: 4pt),
  table.hline(),
  [*步骤*], [*公式*], [*推理规则与依据*],
  table.hline(stroke: 0.5pt),
  [1.], [$forall x (x in A -> x in B)$], [前提],
  [2.], [$forall x (x in B -> x in C)$], [前提],
  [3.], [#h(1.5em) 任取个体常元 $a$], [假设（为 $forall$-引入开启子证明）],
  [4.], [#h(3em) $a in A$], [假设（为 $->$-引入开启子证明）],
  [5.], [#h(3em) $a in A -> a in B$], [$forall$-消去（由 1）],
  [6.], [#h(3em) $a in B$], [$->$-消去 / 假言推理（由 4, 5）],
  [7.], [#h(3em) $a in B -> a in C$], [$forall$-消去（由 2）],
  [8.], [#h(3em) $a in C$], [$->$-消去 / 假言推理（由 6, 7）],
  [9.], [#h(1.5em) $a in A -> a in C$], [$->$-引入（由 4–8，撤销假设 4）],
  [10.], [$forall x (x in A -> x in C)$], [$forall$-引入（由 3–9，因 $a$ 为任意个体）],
  table.hline(),
)
]
#h(2em) 在区分了形式化证明和非形式化证明两种概念之后,让我们回到我们要做的证明题上,介绍一种常见的证明技巧:直接证明\
\
#h(2em) 让我们回看@sec:242 中的一道例题:
#align(center)[证明:若整数$n$为奇数,则$n^2$为奇数]
#h(2em) 让我们回看@sec:242 中对于证明形式上的总结表格
#table(
  columns: (5fr, 11fr),
  stroke: none,          // 先清空所有默认网格线
  inset: (x: 12pt, y: 8pt),
  align: (center, left, left),

  // 1. 顶部粗线
  table.hline(stroke: 1.5pt + black),
  table.header(          // 使用 table.header 可以在跨页时自动重复表头！
    [*要证明的内容*], [*需要完成的任务*]
  ),
    // 2. 表头下方细线
    table.hline(stroke: 0.7pt + black),

    [对所有$x in D,P(x)$成立], [任取$x in D$,在不附加特殊限制的情况下证明$P(x)$为真],
    [存在$x in D,$使$P(x)$成立], [构造一个满足条件的对象，或用其他论证证明其存在],
    [若$P$则$Q$], [在给定范围内，假设$P$成立,证明$Q$],
    [$P$当且仅当$Q$], [分别证明两个方向的蕴含],
    [存在且唯一], [证明存在，再证明任意两个满足条件的对象必相等],
    [$A = B$], [分别证明$A subset.eq B$与$B subset.eq A$],

    // 3. 底部粗线
    table.hline(stroke: 1.5pt + black),
  )
#h(2em) 让我们利用这个表格对@sec:242 中的例题进行证明,观察一下,这个题目可以拆解成如下的形式
#hl[$ forall n in ZZ, #h(1em) (exists k in ZZ,n= 2 k + 1)-->(exists m in ZZ,n^2=2 m + 1) $]\
#h(2em) 这道题目有一个全称量词$ forall n in ZZ$\
#h(2em) 一个蕴含联结词$(exists k in ZZ,n= 2 k + 1)-->(exists m in ZZ,n^2=2 m + 1)$\
#h(2em) 以及两个存在量词$exists k in ZZ,n= 2 k + 1$,$exists m in ZZ,n^2=2 m + 1$\
\
#h(2em) 按照这个结构，证明依次这样进行\
#h(2em) 1.处理最外层的全称量词:$forall n in ZZ$,证明后面若$P$则$Q$形式的命题\
#h(2em) 2.处理蕴含:假设左边成立,即假设$exists k in ZZ$使得$n= 2 k + 1$,证明$exists m in ZZ,n^2=2 m + 1$\
#h(2em) 3.使用前提中的存在性:既然我们已经假设这样的$k$存在,那就取一个满足$n= 2 k + 1$的整数$k$,用它继续推理\
#h(2em) 4.证明结论中的存在性:计算\
$ n^2 = (2 k + 1)^2 = 2(2 k^2 + 2 k) + 1 $
因而取$m = 2 k^2 + 2 k$,就有$m in ZZ and n^2=2 m + 1$,右边的存在命题得证!\
#h(2em) 了解了证明的过程,下面把他写成完整的证明如下:
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *命题*：对于任意整数 $n$，若 $n$ 是奇数，则 $n^2$ 也是奇数。即：
  $ forall n in ZZ, quad (exists k in ZZ, n = 2k + 1) -> (exists m in ZZ, n^2 = 2m + 1) $

  *证明*：

  任取整数 $n in ZZ$。假设 $n$ 是奇数，则根据奇数的定义，存在整数 $k in ZZ$ 使得
  $ n = 2k + 1. $
  对该等式两边同时平方并整理，可得
  $ n^2 = (2k + 1)^2 = 4k^2 + 4k + 1 = 2(2k^2 + 2k) + 1. $
  由于 $k in ZZ$ 且整数对加法与乘法封闭，故 $2k^2 + 2k$ 仍是一个整数。令 $m = 2k^2 + 2k$，则有 $m in ZZ$ 且满足
  $ n^2 = 2m + 1. $
  因此，$n^2$ 也是奇数。由 $n$ 的任意性可知，原命题成立。 $qed$
]
#bluebar[
  #h(2em) *直接证明*也称为逻辑演绎，是指从公认的事实或者公理出发，运用逻辑推演而导出需要证明的命题的真伪的方法。直接证明法一般使用谓词逻辑，运用存在量词或全称量词。
]
#h(2em) 需要特别注意的是直接证明中的几个常见错误:\
//把溯因推理作为证明
#h(2em) 1:#hl[把溯因推理作为证明]:例如要证明
$ a^2 + b^2 >= 2 a b $
#h(2em) 如果从结论出发写成:
$ a^2 + b^2 >= 2 a b ==> (a-b)^2 >=0 $
#h(2em) 草稿纸上可以倒推找思路，#hl[但正式写证明必须从已知的$(a-b)^2 >=0$出发,或者保证每一步都保证双向等价]\
//举特例代替全称证明
#h(2em) 2:#hl[举特例代替全称证明]\
#h(2em) 验证$n=1,3,5$满足$n^2$为奇数,不能证明对所有奇数$n$都成立
\
\
\
\
\
#h(2em) 下面给出另一个直接证明的例子\
#align(center)[证明若函数 $f(x), g(x)$ 在 $D$ 上均单调递增，则 $f(x) + g(x)$ 在 $D$ 上也单调递增]
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *命题*：若函数 $f(x)$ 与 $g(x)$ 在集合 $D$ 上均单调递增，则函数 $h(x) = f(x) + g(x)$ 在 $D$ 上也单调递增。

  *证明*：

  任取 $x_1, x_2 in D$，假设 $x_1 < x_2$。

  由于 $f(x)$ 在 $D$ 上单调递增，根据单调递增的定义，有
  $ f(x_1) < f(x_2). $
  同理，由于 $g(x)$ 在 $D$ 上单调递增，有
  $ g(x_1) < g(x_2). $
  由实数不等式的同向可加性，将上述两式左右两边分别相加，可得
  $ f(x_1) + g(x_1) < f(x_2) + g(x_2), $
  即
  $ h(x_1) < h(x_2). $
  由 $x_1, x_2 in D$ 的任意性可知，函数 $f(x) + g(x)$ 在 $D$ 上单调递增。 $qed$
]
#h(2em) 有时候，前提 $P$ 本身包含了多种可能（例如涉及绝对值 $abs(x)$ 的正负、整数 $n$ 的奇偶性，或前提形如 $P_1 or P_2$），我们无法用一条单一的推理链条走到底。#hl[此时就需要把问题拆分成若干互不遗漏的情形分别直接证明——这就是分类讨论或者说穷举法]
#bluebar[
  #h(2em) *穷举法*，亦称作*分类证明*、*分类分析证明*、*完全归纳法*或*暴力法*，是一种数学证明方法, 它将所求证的命题分为有限种情形或是等价情形的集合，接着依每种类型分别检验该命题是否成立，此乃一种直接证明法。
]
#h(2em) 分类证明有两个关键步骤:\
#hl[
#h(3em) 1.所划分的各类情形必须覆盖整个讨论范围,确保每一个研究对象都至少归属于其中一类\
#h(3em) 2.分别对每一类情形给出证明\
]
#h(2em) 也就是，使用分类证明法证明 $P -> Q$ 成立的一般步骤是：\
#hl[
#h(3em) 1. 拆解前提 $P$，确保其满足完备性：$P ==> (P_1 or P_2 or dots.c or P_k)$；\
#h(3em) 2. 分别证明 $P_1 ==> Q, P_2 ==> Q, dots.c, P_k ==> Q$。\
]
#h(3em) 由此即可合并得出 $P ==> Q$\
#block(
  width: 100%,
  fill: rgb("#fef9e7"),
  stroke: (left: 3pt + rgb("#f1c40f")),
  inset: (x: 12pt, y: 10pt),
)[
  *注（分类的完备性）*：分类讨论的首要原则是保证分类的*完备性*（即“不遗漏”）：所划分的各类情形必须覆盖所有可能出现的情况，不能存在任何漏网之鱼。至于不同情形之间是否允许重叠，在逻辑上并不强制要求——重复讨论只是略显冗余，而一旦遗漏，整个证明便会失效。
]
\
\
#h(2em) 下面针对分类讨论给出2个例题:\
#align(center)[
  1.证明对于任意整数 $n in ZZ$，$n^2 + n$ 都是偶数。\
  2.证明对于任意实数 $x in RR$，都有 $-abs(x) <= x <= abs(x)$。
]
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *例 1*：证明对于任意整数 $n in ZZ$，$n^2 + n$ 都是偶数。

  *证明*：

  任取 $n in ZZ$。由整数的奇偶性可知，$n$ 要么是偶数，要么是奇数，下面分两种情形讨论：

  - *情形 1（$n$ 为偶数）*：存在整数 $k in ZZ$ 使得 $n = 2k$。此时
    $ n^2 + n = (2k)^2 + 2k = 4k^2 + 2k = 2(2k^2 + k). $
    由于 $2k^2 + k in ZZ$，故 $n^2 + n$ 是偶数。

  - *情形 2（$n$ 为奇数）*：存在整数 $k in ZZ$ 使得 $n = 2k + 1$。此时
    $ n^2 + n = (2k + 1)^2 + (2k + 1) = 4k^2 + 6k + 2 = 2(2k^2 + 3k + 1). $
    由于 $2k^2 + 3k + 1 in ZZ$，故 $n^2 + n$ 仍是偶数。

  综上所述，无论 $n$ 为偶数还是奇数，$n^2 + n$ 均为偶数。由 $n$ 的任意性可知，原命题成立。 $qed$
]
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *例 2*：证明对于任意实数 $x in RR$，都有 $-abs(x) <= x <= abs(x)$。

  *证明*：

  任取 $x in RR$。根据绝对值的定义，按 $x$ 的符号分两种情形讨论：

  - *情形 1（$x >= 0$）*：此时 $abs(x) = x$，且 $-abs(x) = -x <= 0 <= x$。因此
    $ -abs(x) <= x = abs(x), $
    即 $-abs(x) <= x <= abs(x)$ 成立。

  - *情形 2（$x < 0$）*：此时 $abs(x) = -x > 0$，从而 $-abs(x) = x$。又因 $x < 0 < abs(x)$，故
    $ -abs(x) = x < abs(x), $
    即 $-abs(x) <= x <= abs(x)$ 依然成立。

  综上所述，对任意 $x in RR$，不等式 $-abs(x) <= x <= abs(x)$ 恒成立。 $qed$
]
#h(2em) 总体而言，分类讨论本质上是直接证明：只要确保所划分的情形*完备（不遗漏）*，并在每一类情形下各自完成直接推导，就能严密地拼合出原命题的完整证明。\
#h(2em) 不过，直接证明与分类讨论都依赖于从前提 $P$ 正面出发、顺向推导出结论 $Q$。当我们遇到“正面推进无从下手”的命题时——例如证明“若 $n^2$ 为偶数，则 $n$ 为偶数”，或证明“$sqrt(2)$ 是无理数”——就需要转换视角，借助逻辑等价与矛盾推理来迂回破局。这正是下一节将要讨论的*间接证明*。


=== 逆否证明与反证法
==== 对位证明法
#h(2em) 下面来看一道题目:\
#align(center)[若整数 $n$ 的平方为奇数，则 $n$ 为奇数]
#h(2em) 让我们尝试使用直接证明的方法对其进行证明:\
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *命题*：对于任意整数 $n$，若 $n^2$ 是奇数，则 $n$ 也是奇数。即：
  $ forall n in ZZ,(exists k in ZZ,n^2=2 k+1) -> (exists m in ZZ,n=2 m+1) $

  *证明*：

  任取整数 $n in ZZ$。假设 $n^2$ 是奇数，则根据奇数的定义，存在整数 $k in ZZ$ 使得
  $ n^2=2 k+1 $
  对该等式两边同时开方，可得
  $ n = plus.minus sqrt(2 k + 1) $
]
#h(2em) 开方这一步直接脱离了整数的四则运算,根本看不出 $n$ 的奇偶性,平方运算（从 $n$ 到 $n^2$）在整数里很好算,逆运算（开方）却不好处理\
#h(2em) 我们不妨从反面来看,如果从$n$为偶数出发,就更容易判断平方的奇偶性,下面引出对位证明法的定义:\
#bluebar[
  #h(2em) *对位证明法*(英语:proof by contrapositive),或称*否定证明法*、*逆否命题法*,是逻辑数学的其中一个证明方法.根据逻辑,$(A->B)<=>(not B -> not A)$,即取其逆否命题
]
#h(2em) 逻辑
$ (A->B)<=>(not B -> not A) $
#h(2em) 的正确性很好证明,下面给出一个包含$A,B,not A,not B,A->B,not A -> not B$的真值表如下:
#align(center)[
  #table(
    columns: 6,
    align: center + horizon,
    inset: (x: 10pt, y: 6pt),
    stroke: 0.6pt + luma(160),
    fill: (_, y) => if y == 0 { rgb("#eaedf0") },
    table.header(
      [$A$], [$B$], [$not A$], [$not B$], [$A -> B$], [$not B -> not A$],
    ),
    [T], [T], [F], [F], [T], [T],
    [T], [F], [F], [T], [F], [F],
    [F], [T], [T], [F], [T], [T],
    [F], [F], [T], [T], [T], [T],
  )
]
#h(2em) 观察可知,$A -> B$与$not B -> not A$具有相同的真值,所以对位证明法是正确的!下面我们尝试使用对位证明法对
$ forall n in ZZ,(exists k in ZZ,n^2=2 k+1) -> (exists m in ZZ,n=2 m+1) $
#h(2em) 进行证明:
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *命题*：对于任意整数 $n$，若 $n^2$ 是奇数，则 $n$ 也是奇数。即：
  $ forall n in ZZ,(exists k in ZZ,n^2=2 k+1) -> (exists m in ZZ,n=2 m+1) $

  *等价命题*：对于任意整数 $n$，若 $n$ 是偶数，则 $n^2$ 也是偶数。即：
  $ forall n in ZZ,not (exists m in ZZ,n=2 m+1)-> not(exists k in ZZ,n^2=2 k+1) $
  即：
  $ forall n in ZZ,(exists m in ZZ,n=2 m) -> (exists k in ZZ,n^2=2 k) $

  *证明等价命题*：
  
  $forall n in ZZ$.假设$n$是偶数。根据偶数的定义，$exists m in ZZ$ 使得:
  $ n = 2 m $
  对该等式两边同时平方并整理，可得
  $ n^2 = (2m)^2 = 4m^2 = 2 dot 2m^2 $
  由于$m in ZZ$且整数对乘法封闭，故$2m^2$仍是一个整数。令$k = 2m^2$,则有$k in ZZ$且满足
  $ n^2=2 k $
  因此,$n^2$也是偶数,故原命题的等价命题$forall n in ZZ,(exists m in ZZ,n=2 m) -> (exists k in ZZ,n^2=2 k)$成立,即原命题成立。$qed$
] 
#h(2em) 对位证明法通过将 $P -> Q$ 转化为 $not Q -> not P$，有效避开了正向推导的障碍。然而，它有两个明显的局限：其一，它要求命题必须具有清晰的蕴含结构；其二，推导过程只能从 $not Q$ 出发，且必须精准地抵达 $not P$。当面对诸如“$sqrt(2)$ 是无理数”这类非蕴含命题，或在证明 $P -> Q$ 时必须同时借助 $P$ 与 $not Q$ 的信息才能推进时，我们需要一种适用范围更广、推导目标更灵活的间接证明方法——*反证法*。
==== 反证法
#h(2em) 反证法是一种古老的证明方法，其思想为：欲证明某命题是假命题，则反过来假设该命题为真。在这种情况下，若能通过正确有效的推理导致逻辑上的矛盾（如导出该命题自身为假，于是陷入命题既真且假的矛盾），则能证明原来的命题为假!\
#h(2em) 反证法可以解决许多直接证明无法解决,且不包含明显蕴含关系的命题,例如经典的:
#align(center)[证明$sqrt(2)$是无理数]
#h(2em) 此道题利用直接证明和对位证明法略显困难,这时候就可以利用我们的利器:反证法!\
#h(2em) 下面给出反证法的一般步骤
+ 假设原命题 $P$ 的否定 $not P$ 为真#footnote[若原命题本身为蕴含式 $A -> B$，则其否定为 $A and not B$。]；
+ 经过一系列正确的推理，得出根据*矛盾律*#footnote[对于任何命题P,$P$和$not P$不能同时为真,即$not(P and not P)$为真]知恒为假的矛盾 $bot$（即推得 $not P -> bot$）；
+ 根据*否定后件律*#footnote[如果$P$，则$Q$。非$Q$。所以，非$P$。]，矛盾的根源只可能是 $not P$ 为假（即 $not (not P)$ 成立，假设不成立）；
+ 根据*排中律*#footnote[对于任何命题$P$,$(P or not P)$为真]，知原命题 $P$ 为真。
#h(2em) 说实话,真很不像人话,所以,用人话说就是:
#hl[
+ 假装你要证明的结论是错的；
+ 顺着这个假设一步步正常往下推，结果推出一个明显离谱、自相矛盾的结论（比如“$1=0$”或“一个数既是奇数又是偶数”）；
+ 既然中间每一步推理都没毛病，那出岔子的只能是开头那个假设——说明“反着来”不对；
+ 既然结论“不可能错”，那它就只能是对的。
]
#h(2em) 其中的矛盾有三种\
#hl[
+ 与已知条件矛盾
+ 与已知定理、公理、定义、法则或显然成立的事实等矛盾
+ 与假设矛盾
]
#h(2em) 下面使用反证法对$sqrt(2)$是无理数进行证明
#block(
  width: 100%,
  stroke: 0.8pt + black,
  radius: 6pt,
  inset: 14pt,
  breakable: false,
)[
  *命题*：$sqrt(2)$ 是无理数（即 $sqrt(2) in.not QQ$）。

*证明*：采用反证法。

假设 $sqrt(2)$ 是有理数，即 $sqrt(2) in QQ$。由有理数的定义，存在互质的正整数 $p, q in ZZ^+$（即 $gcd(p, q) = 1$），使得
$ sqrt(2) = p / q . $

将等式两边平方并去分母，得
$ p^2 = 2q^2 . $

由此可知 $p^2$ 为偶数。因为奇数的平方必为奇数（其逆否命题为“若平方为偶数，则原数为偶数”），故 $p$ 必为偶数。

设 $p = 2k$（其中 $k in ZZ^+$），代入上式得
$ (2k)^2 = 2q^2 ==> 4k^2 = 2q^2 ==> q^2 = 2k^2 . $

同理可知 $q^2$ 为偶数，从而 $q$ 也为偶数。

至此，我们推出 $p$ 与 $q$ 同为偶数，即它们至少有公因数 $2$，这与 $gcd(p, q) = 1$ 的假设相矛盾。

因此假设不成立，原命题成立，即 $sqrt(2)$ 是无理数。$qed$
]
*什么时候该用反证法？* 实际做题时，一般遇到这几种情况可以优先考虑：
- 结论本身是否定的，比如“不是……”“不存在……”；
- 结论里带有“至少”“至多”“唯一”这类词，反着假设往往更好算；
- 已知条件太少，正面根本推不动，把结论取反反而能白捡一条条件来用。

#h(2em)不过反证法也没必要滥用。如果顺着推或者写个逆否命题就能轻松解决，还是直接证更清楚，也更容易看清命题本身的结构。

#h(2em)到这里，最常用的几种证明方法——直接证明、分类讨论、对位证明和反证法——就基本讲完了。不过，这些方法都是用来证明命题“成立”的。如果遇到一个本来就是错的命题，或者写完一段证明总觉得哪一步不太对劲，该怎么办？下一节我们就来聊聊怎么找*反例*，以及怎么检查证明里的漏洞。
=== 反例与证明的检查
==== 1. 反例

#h(2em) 前面讲的都是怎么证明一个命题成立。如果一个命题本身是错的，最直接的证伪方式就是举反例。

#h(2em) 数学里大多数待证命题都是全称命题（即“对所有 $x$ 都成立”）。否定全称命题的逻辑规则是：
$ not (forall x in D, P(x)) <==> exists x in D, not P(x) . $

#h(2em) 如果原命题是带前提的蕴含式 $forall x in D, (A(x) -> B(x))$，它的否定就是：
$ exists x in D, (A(x) and not B(x)) . $

#h(2em) 也就是说，只要找到一个满足所有前提条件、但结论不成立的具体例子，就能说明原命题为假。

#h(2em) 写反例通常包含四步：
+ 给出具体对象 $x_0$（不要含糊地说“取一个很大的数”）；
+ 说明 $x_0$ 在定义域内，且满足命题的所有前提条件；
+ 代入计算或推导，说明 $x_0$ 不满足结论；
+ 得出原命题为假。

#block(
  stroke: 0.5pt + black,
  radius: 6pt,
  inset: 10pt,
  width: 100%,
)[
  *例*：判断命题“对任意实数 $a, b$，若 $a > b$，则 $a^2 > b^2$”的真假。

  *解*：该命题为假。取 $a = 1, b = -2$，显然 $a, b in RR$ 且满足前提 $a > b$。但此时 $a^2 = 1$，$b^2 = 4$，有 $a^2 < b^2$，不满足结论。故原命题为假。
]

#h(2em) 举反例时有两点需要注意：
- 所举的例子必须满足前提条件，否则不算反例（比如用 $a = 1, b = 2$ 去反驳上面的命题是没有意义的）；
- 举例子只能证伪，不能证真。验证再多成立的例子，也证明不了全称命题为真。

==== 2. 证明的检查

#h(2em) 写完证明或阅读别人的证明时，可以按下面几种常见错误逐项检查：

+ *循环论证*：在推导中把要证的结论当成了已知条件。常见于不等式证明里从结论往回推，却忘了说明每一步都是等价变形。
+ *隐含假设与边界遗漏*：等式两边同除某个式子时，有没有确认它不为 $0$；开偶次方或去绝对值时，有没有讨论正负号；分类讨论时，有没有漏掉 $a = 0$、空集、端点等特殊情况。
+ *推导方向搞反*：题目要证 $A -> B$，结果证成了 $B -> A$；或者把逆命题当成了逆否命题。
+ *量词顺序写反*：$forall x exists y$（对每个 $x$ 都有对应的 $y$）和 $exists y forall x$（存在一个对所有 $x$ 都适用的 $y$）含义不同，不能互换。
+ *以偏概全*：只画了特例图或代了几个具体数字，就直接写“同理可得”或“显然”。

#block(
  stroke: 0.5pt + black,
  radius: 6pt,
  inset: 10pt,
  width: 100%,
)[
  *思考题*：下面这段“证明 $1 = 2$”的推导，错在哪一步？#footnote[错在第 4 步：因为前提是 $a = b$，所以 $a - b = 0$，等式两边不能同除以 $0$。]

  设 $a = b$（$a, b != 0$），则：
  + 两边同乘 $a$，得 $a^2 = a b$；
  + 两边同减 $b^2$，得 $a^2 - b^2 = a b - b^2$；
  + 因式分解，得 $(a + b)(a - b) = b(a - b)$；
  + 两边同除以 $(a - b)$，得 $a + b = b$；
  + 因为 $a = b$，代入得 $2b = b$，两边同除以 $b$，得 $2 = 1$。
]
== 本节小结与练习

#h(2em) 本节从命题及其真值出发，逐步建立描述条件关系的逻辑语言。首先，用自然语言引入命题、真命题与假命题；随后介绍逻辑联结词，并依据蕴涵联结词所构成的复合命题的真假，定义充分条件与必要条件。在此基础上，通过两个方向的蕴涵与合取运算引入等价联结词，说明相应复合命题为真恰好对应于充分性与必要性同时成立，由此定义充要条件，并将“互为充要条件”称为“条件等价”


=== 要点回顾

- *命题与逻辑联结词。*
  命题具有确定的真值。$P -> Q$ 仅在 $P$ 真而 $Q$ 假时为假，
  $P <-> Q$ 在两者真值相同时为真。
  两个命题公式逻辑等价，要求它们在所有真值赋值下都具有相同的真值。

- *讨论范围与条件关系。*
  对含变量的条件讨论充分性、必要性或充要性时，要明确变量范围，
  并要求相应的蕴含对范围内每个对象都成立。
  在某一次取值下两个条件同时为真或同时为假，不能据此判定它们在整个范围内等价。

- *量词与命题的否定。*
  $forall$ 要求每个对象都满足条件，$exists$ 要求至少一个对象满足条件，
  $exists!$ 要求恰好一个对象满足条件。
  多重量词的顺序决定变量之间允许怎样依赖。
  取否定时，变量范围与量词的先后顺序保持不变，逐层交换全称量词与存在量词，
  并对它们所作用的条件取否定。

  $ not (forall x in D, P(x)) <=> exists x in D, not P(x) $
  $ not (exists x in D, P(x)) <=> forall x in D, not P(x) $

  蕴含命题的否定满足 $not (P -> Q) <=> P and not Q$。

- *数学陈述的作用。*
  定义约定概念的含义，公理是在给定理论中接受的推理起点。
  定理、引理与推论都需要证明，猜想则尚待证明或反驳。

- *从命题结构确定任务。*
  开始证明前，辨认讨论范围、已知条件与待证结论。
  全称命题要对任意对象作一般论证，存在命题要证明满足条件的对象确实存在。
  充要条件要完成两个方向，存在且唯一要兼顾存在性与唯一性，
  集合相等可以通过双向包含来证明。

- *常用证明方法。*
  直接证明从已知条件出发，利用定义和已有结论推导目标。
  分类讨论要求所列情形覆盖全部可能，并在各类情形下完成证明。
  逆否证明（对位证明）通过证明 $not Q -> not P$ 来证明 $P -> Q$。
  反证法假设待证命题的否定成立，再通过正确推理导出矛盾。

- *反例与证明检查。*
  反驳带前提的全称命题时，反例必须属于讨论范围，满足全部前提而不满足结论。
  一个满足条件的对象也可以用来证明存在命题。
  检查证明时，要核对推理依据、运算条件、量词顺序、分类是否完整以及证明任务是否全部完成。
  一份证明有漏洞，原命题的真假仍需另外判断。

#pagebreak(weak: true)

=== 练习

本组练习沿用正文的符号约定。
判断命题真伪时应说明理由，证明题应写明所讨论对象的范围以及关键推理的依据。
涉及集合时，均在题目给定的共同全集中讨论。

+ #block(breakable: false)[
  *辨认命题与含变量的条件。*
  判断下列各句是否表达命题。若是，判断真假；若不是，说明原因。

  (1) $2 + 3 = 5$。

  (2) $x > 0$，其中只规定 $x in RR$，尚未指定 $x$ 的取值，也未使用量词。

  (3) 存在实数 $x$，使 $x^2 + 1 = 0$。

  (4) 对任意整数 $n$，都有 $n^2 >= 0$。

  (5) 请证明两个奇数的和是偶数。
  ]

+ #block(breakable: false)[
  *真值表与逻辑等价。*
  设 $P,Q$ 为命题，列出四种真值组合，
  分别求 $not P$、$P and Q$、$P or Q$、$P -> Q$、$P <-> Q$ 的真值。
  再用真值表验证下列两个等价关系。

  (1) $not (P -> Q) <=> P and not Q$。

  (2) $(P -> Q) <=> (not Q -> not P)$。
  ]

+ #block(breakable: false)[
  *充分条件、必要条件与充要条件。*
  在各题规定的范围内，判断 $P$ 是 $Q$ 的充分不必要条件、必要不充分条件、
  充要条件，还是既不充分也不必要的条件。
  对成立的方向说明理由，对不成立的方向给出反例。

  (1) $n in ZZ$，$P$ 为“$n$ 是 $6$ 的倍数”，$Q$ 为“$n$ 是 $3$ 的倍数”。

  (2) $x in RR$，$P$ 为“$x > 0$”，$Q$ 为“$x > 1$”。

  (3) $x in RR$，$P$ 为“$x = 0$”，$Q$ 为“$x^2 = 0$”。

  (4) $x in RR$，$P$ 为“$x > 1$”，$Q$ 为“$x < -1$”。
  ]

+ #block(breakable: false)[
  *量词、顺序与变量依赖。*
  将下列陈述写成含量词的命题，判断真假并说明理由。

  (1) 对每个实数 $x$，都存在一个实数 $y$，使 $x + y = 0$。

  (2) 存在一个实数 $y$，使它与每个实数 $x$ 的和都为 $0$。

  (3) 恰好有一个实数 $x$，使 $x^2 = 1$。

  比较 (1) 与 (2)，说明两题中 $y$ 的选取是否可以依赖于 $x$。
  ]

+ #block(breakable: false)[
  *写出命题的否定。*
  对下列命题逐层取否定，使否定符号最终作用于具体条件，
  并将不等式、等式及蕴含的否定化简。

  (1) $forall x in RR, x^2 >= x$。

  (2) $exists n in ZZ, n^2 = 3$。

  (3) $forall x in RR, exists y in RR, y > x + 1$。

  (4) $forall a,b in RR, (a b = 0 -> a = 0)$。
  ]

+ #block(breakable: false)[
  *从定义出发直接证明。*
  证明下列命题，并说明所使用的定义。

  (1) 若整数 $a,b$ 都为奇数，则 $a b$ 为奇数。

  (2) 设 $A,B subset.eq U$，则 $A subset.eq B$ 当且仅当 $A inter B = A$。
  请分别证明两个方向。
  ]

+ #block(breakable: false)[
  *分类讨论。*
  根据绝对值的定义，证明对任意实数 $x,y$，都有

  $ abs(x y) = abs(x) abs(y). $

  写明分类依据，并说明所列情形覆盖全部可能，尤其要注意 $x = 0$ 或 $y = 0$ 的情况。
  ]

+ #block(breakable: false)[
  *逆否证明。*
  证明对任意整数 $a,b$，若 $a b$ 为奇数，则 $a,b$ 都为奇数。

  (1) 写出“$a,b$ 都为奇数”的否定，再写出原命题的逆否命题。

  (2) 证明逆否命题，并说明由此为什么能得出原命题。
  ]

+ #block(breakable: false)[
  *反证法。*
  证明不存在最小的正实数，即不存在正实数 $a$，使得对每个正实数 $x$ 都有 $a <= x$。
  写明反证时所作的假设，以及最后导出的矛盾。
  ]

+ #block(breakable: false)[
  *存在性与唯一性。*
  证明对任意实数 $a$，都存在唯一的实数 $x$，使

  $ 2x + 3 = a. $

  先写出这个命题的量词形式，再分别完成存在性与唯一性的证明。
  证明唯一性时，任取两个满足等式的实数 $x_1,x_2$，说明它们必相等。
  ]

+ #block(breakable: false)[
  *构造反例。*
  下列命题均为假命题。分别给出反例，
  并逐项核对讨论范围、前提条件和待证结论。

  (1) 对任意实数 $x$，若 $x^2 > 1$，则 $x > 1$。

  (2) 对任意集合 $A,B,C subset.eq U$，若 $A subset.eq B union C$，
  则 $A subset.eq B$ 或 $A subset.eq C$。
  请给出具体的有限全集 $U$ 和集合 $A,B,C$。
  ]

+ #block(breakable: false)[
  *检查证明。*
  阅读下面两段推理，分别指出问题，判断原结论的真假，
  并给出正确的结论或论证。

  (1) “方程 $x^2 = x$ 只有一个实数解 $x = 1$。
  因为在等式两边同除以 $x$，就得到 $x = 1$。”

  (2) “对每个整数 $n$，$n^2 + n$ 都是偶数。
  因为取 $n = 0,1,2$ 时，$n^2 + n$ 分别为 $0,2,6$，都是偶数，故原命题成立。”

  比较两题，说明发现一份证明有漏洞后，为什么还需要另外判断原命题的真假。
  ]
