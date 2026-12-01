在终端中直接执行`python`命令，或是直接运行`python.exe`，会出现下图所示的界面：

#image("../图片/python-repl.png")

这个就是Python的REPL模式。#quote[REPL]指#quote[Read-Eval-Print Loop]，即#quote[读取-求值-输出 循环]。它是一种交互式的编程环境，用户每输入一行代码就会立刻执行并显示结果。比如：

#image("../图片/repl-example.png")

REPL的好处有很多：

1. 方便用户立刻看到代码的作用。

2. 无需创建Python文件就可以直接执行Python代码。

3. 方便进行一些简单的功能实现和测试。

4. 可以把它当作计算器使用：

#image("../图片/repl-calc.png")

在REPL中输入`help(对象)`可以查看函数、类等的帮助文档，比如`help(print)`。

要退出REPL，可以输入`exit()`，或按下`Ctrl+Z`后回车（Windows）、`Ctrl+D`（macOS/Linux）。
