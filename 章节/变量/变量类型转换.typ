#import "../../lib.typ": None, table_align, SeeAlso

#table(
  align: table_align(rows: (0,), columns: (0, 1, 4)),
  columns: (14%, 8%, 34%, 24%, 20%),
  table.header([从], [到], [C], [Python], [备注]),
  [浮点数],
  [整数],
  [
    ```c
    (int)x
    ```
  ],
  [
    ```py
    int(x)
    ```
  ],
  [都是直接舍去小数部分（向零取整）],

  [整数],
  [浮点数],
  [
    ```c
    (float)x
    ```
  ],
  [
    ```py
    float(x)
    ```
  ],
  [#None],

  [整数],
  [字符串],
  [
    ```c
    char s[256];
    sprintf(s, "%d", x); // 十进制
    sprintf(s, "%b", x); // 二进制（C23）
    sprintf(s, "%o", x); // 八进制
    sprintf(s, "%X", x); // 十六进制
    ```
  ],
  [
    ```py
    str(x) # 十进制
    bin(x) # 二进制
    oct(x) # 八进制
    hex(x) # 十六进制
    ```
  ],
  [
    C语言需要`#include <stdio.h>`

    Python的结果带有前缀，如`bin(5)`的结果为`'0b101'`
  ],

  [字符串],
  [整数],
  [
    ```c
    strtol(x, NULL, 10); // 十进制
    strtol(x, NULL, 2); // 二进制
    strtol(x, NULL, 8); // 八进制
    strtol(x, NULL, 16); // 十六进制
    ```
  ],
  [
    ```py
    int(x) # 十进制
    int(x, 2) # 二进制
    int(x, 8) # 八进制
    int(x, 16) # 十六进制
    ```
  ],
  [
    C语言需要`#include <stdlib.h>`

    字符串格式不正确时，Python会抛出`ValueError`异常
  ],

  [字符串],
  [浮点数],
  [
    ```c
    strtod(x, NULL);
    ```
  ],
  [
    ```py
    float(x)
    ```
  ],
  [C语言需要`#include <stdlib.h>`],

  [任意类型],
  [布尔],
  [
    ```c
    (bool)x
    ```
  ],
  [
    ```py
    bool(x)
    ```
  ],
  [`0`、`0.0`、空字符串、空容器和`None`转换为`False`，其余一般为`True`],

  [可迭代对象 #footnote[详情#SeeAlso(l: <Iterate>, name: "章节")]<iterable>],
  [列表],
  [#None],
  [
    ```py
    list(x)
    ```
  ],
  [#None],

  [可迭代对象 @iterable],
  [元组],
  [#None],
  [
    ```py
    tuple(x)
    ```
  ],
  [#None],

  [可迭代对象 @iterable],
  [集合],
  [#None],
  [
    ```py
    set(x)
    ```
  ],
  [#None],

  [可迭代对象 @iterable],
  [字典],
  [#None],
  [
    ```py
    dict(x)
    ```
  ],
  [需要满足特定格式的序列，如#linebreak()`[['k1', 1], ['k2', 2]]`],
)
