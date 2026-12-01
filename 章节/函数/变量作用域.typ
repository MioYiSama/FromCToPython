C语言中，根据*作用域*（Scope）的不同，变量#footnote[暂不考虑静态变量]被分为*局部变量*（Local Variable）和*全局变量*（Global Variable）。在代码块内声明的变量均为局部变量，否则是全局变量。一个变量只能在作用域内被访问。

在Python中，变量的作用域和代码块*无关*，只有*函数*#footnote[还有类定义、推导式等，这里暂不讨论]才会创建新的作用域。在函数内创建的变量均为局部变量，在函数外（文件的最外层）创建的变量均为全局变量。因此，`if`、`for`、`while`等语句中创建的变量，在语句结束后依然可以访问：

#rect[
  ```py
  for i in range(3):
    y = i * 2

  print(i, y) # 输出2 4
  ```
]

观察下面的代码：

#rect[
  ```py
  def f():
    print(x)

  x = 0
  f() # 输出0
  ```
]

`x`不在函数内，所以为全局变量。在函数`f()`中`print(x)`会访问全局变量`x`。

但是函数内一旦出现了对某个变量的赋值操作（不论在函数的哪个位置），这个变量就会变成局部变量。下面的代码就展示出了局部变量和全局变量的差异：

#rect[
  ```py
  def f():
    x = 1
    print(x)

  x = 0
  f() # 输出1
  print(x) # 输出0
  ```
]

由于#quote[不论在函数的哪个位置]，下面的代码会出现`UnboundLocalError`异常，因为`x`被视为局部变量，而在`print(x)`时它还没有被赋值：

#rect[
  ```py
  def f():
    print(x) # 报错
    x = 1

  x = 0
  f()
  ```
]

如果我们想在函数内修改全局变量，而非创建局部变量，就需要使用#quote[`global`]关键字，在函数内声明该变量为全局变量：

#rect[
  ```py
  def f():
    global x # 声明x为全局变量
    x = 1
    print(x)

  x = 0
  f() # 输出1
  print(x) # 输出1
  ```
]

Python的函数内还可以定义函数。内层函数可以访问外层函数的变量，如果要修改外层函数的变量，需要使用#quote[`nonlocal`]关键字：

#rect[
  ```py
  def counter():
    count = 0
    def add():
      nonlocal count # 声明count为外层函数的变量
      count += 1
      return count
    return add

  c = counter()
  c() # 返回1
  c() # 返回2
  ```
]

像`add`这样记住了外层函数变量的函数，被称为#quote[*闭包*]（Closure）。

Python查找变量的顺序为：局部（Local）#sym.arrow 外层函数（Enclosing）#sym.arrow 全局（Global）#sym.arrow 内置（Built-in），这被称为*LEGB规则*。
