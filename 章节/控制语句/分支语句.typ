#import "../../lib.typ": table_align

注：

- Python的条件不需要用括号括起来

- `match`语句中的`case`执行完后*不会*继续执行下一个`case`（即没有C语言中的#quote[穿透]），因此不需要`break`。多个值可以用`|`合并，如`case 1 | 2:`

#table(
  align: table_align(rows: (0,), columns: (0,)),
  columns: 3,
  table.header([分支], [C], [Python]),
  [如果],
  [
    ```c
    if (x) {
    }
    ```
  ],
  [
    ```py
    if x:
      pass
    ```
  ],

  [否则如果],
  [
    ```c
    else if (x) {
    }
    ```
  ],
  [
    ```py
    elif x:
      pass
    ```
  ],

  [否则],
  [
    ```c
    else {
    }
    ```
  ],
  [
    ```py
    else:
      pass
    ```
  ],

  [选择 #footnote[需要Python 3.10及以上版本]],
  [
    ```c
    switch (x) {
      case 0:
        break;
      default:
        break;
    }
    ```
  ],
  [
    ```py
    match x:
      case 0:
        pass
      case _:
        pass
    ```
  ],

  [条件表达式],
  [
    ```c
    y = x > 0 ? x : -x;
    ```
  ],
  [
    ```py
    y = x if x > 0 else -x
    ```
  ],
)
