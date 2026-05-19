# SI200MiniReview

SI200MiniReview提供了一个适用于上海科技大学SI200课程小综述的文档类`si200-mini-review`，以Git子模块方式引入，基于`article`。

SI200MiniReview是LumosLaTeX计划的一部分：https://github.com/liyuxuan3003/LumosLaTeX

若需要完整的模板工程，参见SI200MiniReviewTemplate：https://github.com/liyuxuan3003/SI200MiniReviewTemplate

## 主要特点

- 仿SI200提供的Word模板版式，Times New Roman字体，1.5倍行距。
- `\maketitle`重定义以显示“Mini Review over ...”以及作者和学号。
- `\makenotice`命令用于输出声明和字数。
- `Question`环境自动输出五个问题的题干。

## 引入方式

SI200MiniReview以Git子模块的形式引入项目

```bash
git submodule add git@github.com:liyuxuan3003/SI200MiniReview.git si200-mini-review
```

在主文件顶层指定输入路径

```latex
\makeatletter\def\input@path{{si200-mini-review}}\makeatother
```

使用文档类

```latex
\documentclass{si200-mini-review}
```

## 自定义命令

### `\studentid`、`\maketitle`、`\makenotice`

小综述信息命令。

| 命令 | 说明 |
|------|------|
| `\studentid{id}` | 设置文档标题中的学号 |
| `\makenotice{count}` | 输出声明及字数统计 |

## 自定义环境

### `Question`

小综述的问题环境。

```latex
\begin{Question}{n}
    ...
\end{Question}
```

| 序号 | 格式 | 类型 | 说明 |
|------|------|------|------|
| 1 | `{n}` | 必选 | 问题编号（1-5），对应五道预设题目 |

五道预设题目

| n | 题干 |
|---|------|
| 1 | What is the research problem, and what is the significance of the research? |
| 2 | What is state-of-the-art research status of the research problem? |
| 3 | Describe the methodology of the paper, and describe the advantage of the proposed method over state-of-the-art. |
| 4 | What is the conclusion? On what way can one can possibly improve the performance of the method. |
| 5 | What is the inspiration of the paper to your own research, like on writing, on theory development, on experimental design, or on research idea etc.? |
