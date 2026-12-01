#import "../../lib.typ": None, table_align, SeeAlso

集合（Set）和数学中的集合类似，不能有重复的元素，并且元素是*无序*的#footnote[有时会发现由小整数组成的集合看起来是从小到大排列的，这只是集合内部实现（哈希表）带来的巧合，不能依赖这种顺序]，因此集合*无法使用*索引等相关功能。

集合的元素必须是*可哈希*（Hashable）的。简单来说，整数、浮点数、字符串、元组等不可变的值可以作为集合的元素，而列表、字典、集合等可变的值不行。

集合最常见的用途是*去重*，以及快速判断某个元素是否存在（`x in s`的速度远快于`x in 列表`）：

#rect[
  ```py
  a = [3, 1, 3, 2, 1]
  list(set(a)) # 去重，顺序不确定，如[1, 2, 3]
  ```
]

注意：空集合只能用`set()`创建，因为`{}`表示的是空*字典*。

集合创建#SeeAlso(l: <Var>, name: "章节")

集合的常用方法：

#table(
  align: table_align(rows: (0,), columns: (0,)),
  columns: 4,
  table.header([功能], [参数], [举例], [结果]),
  [添加元素],
  [
    ```py
    # obj：元素
    add(obj)
    ```
  ],
  [
    ```py
    a = {1, 2}
    a.add(3)
    print(a)
    ```
  ],
  [
    ```py


    {1, 2, 3}
    ```
  ],

  [清空集合],
  [
    ```py
    clear()
    ```
  ],
  [
    ```py
    a = {1, 2, 3}
    a.clear()
    print(a)
    ```
  ],
  [
    ```py


    set()
    ```
  ],

  [复制集合],
  [
    ```py
    copy()
    ```
  ],
  [
    ```py
    a = {1, 2, 3}
    b = a.copy()
    print(b)
    ```
  ],
  [
    ```py


    {1, 2, 3}
    ```
  ],

  [扩充集合],
  [
    ```py
    # iterable：可迭代对象
    update(iterable)
    ```
  ],
  [
    ```py
    a = {1, 2}
    a.update({3, 4})
    print(a)
    ```
  ],
  [
    ```py


    {1, 2, 3, 4}
    ```
  ],

  [删除元素],
  [
    ```py
    # value：元素
    # 元素不存在会抛出KeyError
    remove(value)
    # 元素不存在不会报错
    discard(value)
    # 移除任意一个元素并返回它
    pop()
    ```
  ],
  [
    ```py
    a = {1, 2}
    a.remove(2)
    print(a)
    print(a.pop())
    print(a)
    ```
  ],
  [
    ```py


    {1}
    1
    set()
    ```
  ],

  [集合运算],
  [
    ```py
    union(*others) # 并集
    intersection(*others) # 交集
    difference(*others) # 差集
    # 对称差集（只属于其中一个集合的元素）
    symmetric_difference(other)
    ```
  ],
  [
    ```py
    {1}.union({2}, {3})
    {1, 2}.intersection({2, 3})
    {1, 2}.difference({2, 3})
    {1, 2}.symmetric_difference({2, 3})

    # 也可以使用运算符
    {1, 2} | {2, 3}
    {1, 2} & {2, 3}
    {1, 2} - {2, 3}
    {1, 2} ^ {2, 3}
    ```
  ],
  [
    ```py
    {1, 2, 3}
    {2}
    {1}
    {1, 3}


    {1, 2, 3}
    {2}
    {1}
    {1, 3}
    ```
  ],

  [集合关系],
  [
    ```py
    issubset(other) # 是否是other的子集
    issuperset(other) # 是否是other的超集
    ```
  ],
  [
    ```py
    {1, 2}.issubset({1, 2, 3})
    {1, 2, 3}.issuperset({1, 2})
    {1, 2} <= {1, 2, 3}
    ```
  ],
  [
    ```py
    True
    True
    True
    ```
  ],
)
