注：

- Python的逻辑运算符同样具有*短路*（Short-circuit）特性

- Python的`and`和`or`返回的不一定是布尔值，而是*决定结果的那个操作数*。比如`0 or 'b'`的结果为`'b'`，`1 and 'a'`的结果为`'a'`。因此常用`name = name or '默认值'`来设置默认值

#table(
  align: center,
  columns: 3,
  table.header([运算符], [C], [Python]),
  [与],
  [
    ```c
    x && y;
    ```
  ],
  [
    ```py
    x and y
    ```
  ],

  [或],
  [
    ```c
    x || y;
    ```
  ],
  [
    ```py
    x or y
    ```
  ],

  [非],
  [
    ```c
    !x;
    ```
  ],
  [
    ```py
    not x
    ```
  ],
)
