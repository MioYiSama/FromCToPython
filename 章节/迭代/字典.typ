#import "../../lib.typ": None, table_align

*字典*（Dictionary）存储的元素为一个值到另一个值的*映射*（Mapping）关系。比如对于下面的字典a：

#rect[
  ```py
  a = {
    "name": "Mike",
    "age": 18
  }
  ```
]

`"name"`被映射为了`"Mike"`，`"age"`被映射为`18`。并且我们把映射前的值称作#quote[*键*]（Key），映射后的值称为#quote[*值*]（Value），由它们二者组成的整体被称为#quote[*键值对*]（Key-Value Pair）。因此我们也可以把字典看成由键值对组成的集合（Collection）。

字典和数学中的（单值）函数类似，一个键只能被映射成一个值（当然不同的键可以被映射为同一个值），因此字典中存储的键是不重复的，并且我们可以用“键”作为*索引*来访问“值”，比如`a["name"]`的结果为`"Mike"`。

注：

- 和集合的元素一样，字典的键必须是*可哈希*的（如整数、字符串、元组），而值可以是任意类型

- 从Python 3.7开始，字典会保持键值对的*插入顺序*

- 用`for`遍历字典时，得到的是字典的*键*。如果需要同时得到键和值，可以使用`for k, v in a.items():`

与集合（Set）相同或相似的方法：

#table(
  align: center + horizon,
  columns: 3,
  table.header([字典], [集合], [备注]),
  [`clear()`], [`clear()`], [#None],
  [`copy()`], [`copy()`], [#None],
  [`popitem()`#linebreak()`pop(key[, default])`],
  [`pop()`],
  [
    字典的`popitem()`会删除并返回*最后插入*的键值对；
    #linebreak()
    字典的`pop`会删除`key`所对应的键值对，并返回对应的值。
    #linebreak()
    如果该键不存在，则返回`default`；
    #linebreak()
    若没有传入`default`，则抛出`KeyError`
  ],

  [`update(other)`], [`update(other)`], [添加字典`other`中的所有键值对。#linebreak()如果键已存在则*覆盖*原有的值],
)

字典的常用方法和操作：

#table(
  align: table_align(rows: (0,), columns: (0,)),
  columns: (14%, 33%, 23%, 30%),
  table.header([功能], [参数], [举例], [结果]),
  [访问值],
  [
    ```py
    # 键不存在时抛出KeyError
    a[key]
    ```
  ],
  [
    ```py
    a = {1: 2}
    a[1]
    ```
  ],
  [
    ```py

    2
    ```
  ],

  [添加或修改元素（映射）],
  [
    ```py
    # 键已存在时覆盖原有的值
    a[key] = value
    ```
  ],
  [
    ```py
    a = {}
    a[1] = 2
    print(a)
    ```
  ],
  [
    ```py


    {1: 2}
    ```
  ],

  [删除元素],
  [
    ```py
    del a[key]
    ```
  ],
  [
    ```py
    a = {1: 2, 3: 4}
    del a[1]
    print(a)
    ```
  ],
  [
    ```py


    {3: 4}
    ```
  ],

  [获取字典中的所有元素],
  [
    ```py
    # 获取所有键值对
    items()
    # 获取所有键
    keys()
    # 获取所有值
    values()
    ```
  ],
  [
    ```py
    dic = {
      1: 2,
      2: 3
    }
    dic.items()
    dic.keys()
    dic.values()
    ```
  ],
  [
    ```py




    dict_items([(1, 2), (2, 3)])
    dict_keys([1, 2])
    dict_values([2, 3])
    ```
  ],

  [获取值或默认值],
  [
    ```py
    get(
      # 键
      key,
      # 键不存在时返回的默认值
      default=None
    )
    ```
  ],
  [
    ```py
    dic = {1:'1', 2:'2'}

    dic.get(0, 99)
    dic.get(1, 99)
    ```
  ],
  [
    ```py


    99
    '1'
    ```
  ],

  [设置默认值],
  [
    ```py
    setdefault(
      key,
      # 键不存在时让键映射为default
      default=None
    ) # 返回键对应的值
    ```
  ],
  [
    ```py
    dic = {1:'1', 2:'2'}
    dic.setdefault(0, 5)
    print(dic)
    dic.setdefault(1, 5)
    print(dic)
    ```
  ],
  [
    ```py

    5
    {1: '1', 2: '2', 0: 5}
    '1'
    {1: '1', 2: '2', 0: 5}
    ```
  ],
)
