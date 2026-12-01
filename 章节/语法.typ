#import "../lib.typ": SeeAlso, table_align

#table(
  align: table_align(rows: (0, 1), columns: (0,)),
  columns: (16%, 42%, 42%),
  table.header([语法], [C], [Python]),
  [*语句*#linebreak()（Statement）],
  [每条语句必须以*分号*（Semicolon）结尾],
  [
    一般情况下，语句之间*按行*分隔，不需要分号。

    但是如果需要在同一行内写多条语句，就需要使用分号分隔
  ],

  [*注释*#linebreak()（Comment）],
  [
    ```c
    // 单行注释

    /*
      多行注释
    */
    ```
  ],
  [
    ```py
    # 单行注释

    """
    多行注释
    """

    '''
    多行注释
    '''
    ```
  ],

  [*代码块*#linebreak()（Code Block）],
  [
    ```c
    {
    }
    ```
  ],
  [
    ```py
    statement:
      pass
    ```
  ],
)

注：

- Python中真正的注释只有`#`。所谓的#quote[多行注释]其实是一个没有被使用的多行字符串#footnote[位于函数、类开头的多行字符串被称为*文档字符串*（Docstring），用于说明函数或类的用途]，只是效果和注释类似

- Python的代码块由*缩进*（Indent）决定，只有缩进相同且相邻的代码才属于同一代码块。官方风格指南（PEP 8）推荐每级缩进使用*4个空格*，本文档为了节省版面使用2个空格

- Python的代码块无法独立存在，只能在特定语句#footnote[控制语句、函数定义、类定义等]的冒号后出现，并且代码块内必须有代码（若不需要执行任何代码，用关键字`pass`作为占位符）

- 如果Python的代码块内只有一行代码，可以将其和冒号写于同一行，比如`if x: print(x)`
