#import "../../lib.typ": table_align

注：*标识符*（Identifier）指变量、函数、类等

#table(
  align: table_align(rows: (0,), columns: ()),
  columns: (50%, 50%),
  table.header([C], [Python]),
  [
    ```c
    #include <标准库头文件.h>
    #include "头文件.h"
    ```
  ],
  [
    ```py
    import 模块
    import 模块 as 别名

    import 模块.子模块.子模块
    import 模块.子模块.子模块 as 别名

    from 模块 import 标识符
    from 模块 import 标识符 as 别名

    from 模块 import 标识符1, 标识符2, 标识符3
    from 模块 import * # 导入所有标识符
    ```
  ],
)

注：

- C语言的`#include`是把头文件的内容原样复制过来，而Python的`import`会执行模块并创建一个模块对象，同一个模块无论被导入多少次都只会执行一次

- 不推荐使用`from 模块 import *`，因为它会让人难以分辨标识符的来源，还可能覆盖已有的同名标识符
