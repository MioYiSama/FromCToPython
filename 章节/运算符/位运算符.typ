#import "../../lib.typ": table_align

注：

- Python的整数没有位数限制，也没有无符号整数，因此`~x`的结果永远是`-x - 1`

#table(
  align: center,
  columns: 3,
  table.header([运算符], [C], [Python]),
  [与],
  [
    ```c
    x & y;
    ```
  ],
  [
    ```py
    x & y
    ```
  ],

  [或],
  [
    ```c
    x | y;
    ```
  ],
  [
    ```py
    x | y
    ```
  ],

  [取反],
  [
    ```c
    ~x;
    ```
  ],
  [
    ```py
    ~x
    ```
  ],

  [异或],
  [
    ```c
    x ^ y;
    ```
  ],
  [
    ```py
    x ^ y
    ```
  ],

  [左移],
  [
    ```c
    x << y;
    ```
  ],
  [
    ```py
    x << y
    ```
  ],

  [右移],
  [
    ```c
    x >> y;
    ```
  ],
  [
    ```py
    x >> y
    ```
  ],
)
