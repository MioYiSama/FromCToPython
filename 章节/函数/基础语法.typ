#import "../../lib.typ": table_align

注：

- Python的函数无法像C语言一样拆分“声明”和“实现”，换句话说Python的函数在声明的同时就要包含实现。

#table(
  align: table_align(rows: (0,), columns: (0, 1)),
  columns: 4,
  table.header([参数], [返回值], [C], [Python]),
  [无],
  [无],
  [
    ```c
    void f() {
    }

    void f() {
      return;
    }
    ```
  ],
  [
    ```py
    def f():
      pass

    def f():
      return
    ```
  ],

  [无],
  [有],
  [
    ```c
    int f() {
      return 0;
    }
    ```
  ],
  [
    ```py
    def f():
      return 0
    ```
  ],

  [有],
  [无],
  [
    ```c
    void f(int x) {
    }
    ```
  ],
  [
    ```py
    def f(x):
      pass
    ```
  ],

  [有],
  [有],
  [
    ```c
    int f(int x) {
      return x;
    }
    ```
  ],
  [
    ```py
    def f(x):
      return x
    ```
  ],

  [多个],
  [无],
  [
    ```c
    void f(int x, int y) {
    }
    ```
  ],
  [
    ```py
    def f(x, y):
      pass
    ```
  ],

  [有],
  [多个],
  [
    ```c
    void f(int x, int* a, int* b) {
      *a = x;
      *b = x * 2;
    }
    ```
  ],
  [
    ```py
    def f(x):
      return x, x * 2

    a, b = f(1)
    ```
  ],
)

注：

- Python的函数如果没有执行`return`语句，或`return`后面没有值，则返回`None`

- Python返回多个值，实际上是返回了一个元组，再通过多重赋值（解包）分别赋给多个变量
