#quote[*迭代*]（Iteration）指依次访问一组元素中的每一个元素的过程。比如，在C语言中遍历数组：

#rect[
  ```c
  int a[5];
  for(int i = 0; i < 5; ++i)
    printf("%d\n", a[i]);
  ```
]

每一次循环都可以被看作是对数组的一次迭代。在Python里有许多种可以被迭代的变量，它们被统称为#quote[*可迭代对象*]（Iterable）。最常见的可迭代对象就是列表，它和C语言的数组类似，但是它有许多独特的功能和特性（详情请阅读后面的序列章节）。字符串、元组、集合、字典、区间、文件等也都是可迭代对象。

=== for循环

所有可迭代对象都可以使用for循环遍历，其语法为#quote[`for 元素 in 可迭代对象`]。比如：

#rect[
  ```py
  for i in [4,5,6]:
    print(i)
  ```
]

输出结果为：

#rect[
  ```
  4
  5
  6
  ```
]

如果在遍历时还需要知道元素的序号，可以使用`enumerate`；如果需要同时遍历多个可迭代对象，可以使用`zip`：

#rect[
  ```py
  names = ['Mike', 'Amy']
  ages = [18, 20]

  for i, name in enumerate(names):
    print(i, name) # 依次输出 0 Mike 和 1 Amy

  for name, age in zip(names, ages):
    print(name, age) # 依次输出 Mike 18 和 Amy 20
  ```
]

Python的`for`和`while`循环后面还可以跟一个`else`代码块，它只在循环*没有*被`break`中断时执行。比如：

#rect[
  ```py
  for x in a:
    if x < 0:
      print('找到了负数')
      break
  else:
    print('没有负数')
  ```
]

注：不要在遍历列表、字典、集合的同时往其中添加或删除元素，否则可能出现意料之外的结果或异常。

=== yield关键字与生成器

有的时候，我们希望函数可以*逐个*产生多个值，这个时候就可以使用#quote[`yield`]关键字。比如：

#rect[
  ```py
  def f():
    yield 1
    yield 2
    yield 3
  ```
]

`yield`和`return`类似，都可以让函数返回一个值，但不同的是`yield`不会让函数结束，而是让函数*暂停*，等到需要下一个值的时候再从暂停的地方继续执行，因此我们可以借助它让函数产生多个值。

调用有`yield`的函数之后，函数体并不会立即执行，而是会返回一个名为#quote[*生成器*]（Generator）的对象。顾名思义，#quote[生成器]就是可以生成多个值的对象。
生成器可以被遍历，属于可迭代对象。
我们可以用`for`循环遍历生成器生成的值。比如：

#rect[
  ```py
  for i in f():
    print(i)
  ```
]

输出结果为：

#rect[
  ```
  1
  2
  3
  ```
]

=== 生成器的简化写法

生成器还有一个简化写法，被称为#quote[*生成器表达式*]（Generator Expression）：

#rect[
  ```py
  (表达式 for 变量 in 可迭代对象)
  # 比如 (i * i for i in [1, 2, 3]) 结果为 1, 4, 9
  ```
]

这种写法从前往后被分为两部分：*表达式部分*和*循环部分*。表达式部分就是需要生成的值，循环部分就是表达式中的循环变量。

生成器中的#quote[循环部分]还可以是多重循环，比如：

#rect[
  ```py
  (i + j for i in [1, 2] for j in [3, 4]) # 生成结果为4, 5, 5, 6
  ```
]

#quote[循环部分]的后面还可以加入`if`判断进行元素筛选：

#rect[
  ```py
  (i for i in [1, 2, 3, 4] if i % 2 == 0) # 生成结果为2, 4
  ```
]

=== 惰性求值

假如你尝试输出（`print`）一个生成器，会发现输出结果为#quote[`<generator object <genexpr> at ...>`]。
实际上，生成器并不会立刻生成出所有值，而是只有被迭代的时候才会生成值。这种特性被称为#quote[*惰性求值*]（Lazy Evaluation），意思是它不会积极地求出值，而是只有等到被需要的时候再求。

惰性求值的好处是节省内存：比如`sum(i * i for i in range(10**8))`不需要先创建一个有一亿个元素的列表#footnote[当生成器表达式是函数的唯一参数时，可以省略生成器表达式外面的括号]。

但也正因为如此，生成器只能被遍历*一次*。遍历完之后，生成器就#quote[空]了：

#rect[
  ```py
  g = (i for i in range(3))
  print(list(g)) # 输出[0, 1, 2]
  print(list(g)) # 输出[]
  ```
]
