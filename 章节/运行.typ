#import "../lib.typ": SeeAlso, table_align

#table(
  align: table_align(rows: (0,), columns: (0,)),
  columns: (18%, 41%, 41%),
  table.header([运行], [C], [Python]),
  [*执行方式*],
  [
    C语言属于*编译型语言*，需要通过*编译器*（Compiler）*编译*（Compile）成二进制的机器指令才能运行
  ],
  [
    Python属于*解释型语言*，不需要手动编译，而是由*解释器*（Interpreter）直接*解释*（Interpret）运行#footnote[严格来说，官方解释器CPython会先把源代码编译成*字节码*（Bytecode），再执行字节码。但这一过程是自动完成的，使用者无需关心]
  ],

  [*入口点*（Entry Point）],
  [
    `main()`函数
  ],
  [
    从源文件的第一行开始，自上而下依次运行
  ],

  [（终端）*运行*],
  [
    ```bash
    # gcc为C语言的编译器
    gcc main.c -o main.exe
    main.exe
    ```
  ],
  [
    ```bash
    # python为Python的解释器
    python main.py
    ```
  ],
)

注：

- 在macOS和Linux上，Python解释器的命令通常为`python3`

- Python中也有类似`main()`函数的写法，详情#SeeAlso(l: <Main>, name: "章节")

- #SeeAlso(l: <InstallPython>, name: "附录")

- #SeeAlso(l: <REPL>, name: "附录")
