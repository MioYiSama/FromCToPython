#import "../../lib.typ": SeeAlso

区间有三种创建方式：

#rect[
  ```py
  range(end)
  range(start, end)
  range(start, end, step)
  ```
]

其中start，end，step分别表示起始值，结束值和步长。步长指相邻两个数之间的变化量。并且start默认为0，step默认为1。

注意：区间*不包含*结束值，比如：

#rect[
  ```py
  list(range(5)) # [0, 1, 2, 3, 4]
  list(range(2, 5)) # [2, 3, 4]
  list(range(0, 10, 3)) # [0, 3, 6, 9]
  list(range(5, 0, -1)) # [5, 4, 3, 2, 1]
  ```
]

区间和生成器一样不会把所有整数都存在内存中，因此即使是`range(10**18)`也几乎不占内存。但和生成器不同的是，区间可以被多次遍历，也支持索引和`len()`。

使用方法#SeeAlso(l: <Var>, name: "章节")
