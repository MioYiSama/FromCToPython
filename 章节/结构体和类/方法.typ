#quote[*方法*]（Method）指定义在类中的函数，这是Python的类和C语言的结构体的*最核心、最根本的区别*。

Python和C一样，访问属性和方法都使用#quote[`.`]（点号）。

方法的调用方式和函数类似，区别在于需要在方法前面加上#quote[`实例.`]或#quote[`类.`]，比如：

#rect[
  ```py
  x.f() # x为实例
  A.g() # A为类
  ```
]

=== 方法的种类

Python的方法分为三种：

#table(
  align: center + horizon,
  columns: 4,
  table.header([种类], [定义方式], [第一个参数], [用途]),
  [*实例方法*#linebreak()（Instance Method）], [直接定义], [实例本身（`self`）], [操作某个实例的数据，最常用],
  [*类方法*#linebreak()（Class Method）], [加上`@classmethod`], [类本身（`cls`）], [操作类的数据，或用于创建实例],
  [*静态方法*#linebreak()（Static Method）], [加上`@staticmethod`], [无], [和类相关的普通函数],
)

比如：

#rect[
  ```py
  class Point:
    def __init__(self, x, y):
      self.x = x
      self.y = y

    def norm(self): # 实例方法
      return (self.x ** 2 + self.y ** 2) ** 0.5

    @classmethod
    def origin(cls): # 类方法
      return cls(0, 0)

    @staticmethod
    def distance(p, q): # 静态方法
      return ((p.x - q.x) ** 2 + (p.y - q.y) ** 2) ** 0.5

  p = Point(3, 4)
  p.norm() # 5.0
  o = Point.origin() # Point(0, 0)
  Point.distance(p, o) # 5.0
  ```
]

一般情况下，#quote[方法]都指*实例方法*。

=== 魔术方法

Python有这样一类方法，我们并不直接通过`实例.方法(...)`的方式调用它，而是由Python在特定的时机自动调用，这样的方法就是*魔术方法*（Magic Method）#footnote[也称为#quote[特殊方法]（Special Method）]。

魔术方法的名字都有一个特点：`__方法名__`，即名字前后都有两个下划线。

最常用的魔术方法是`__init__`，它会在创建对象的时候被调用，专门用来初始化对象的属性等。

还有一些魔术方法，如`__add__`、`__sub__`、`__mul__`、`__eq__`等，它们分别对应了`+`、`-`、`*`、`==`等运算符。对类的实例使用这些运算符的时候，实际上就相当于调用这些方法。

在类中定义和运算符相对应的魔术方法的过程，被称作#quote[*运算符重载*]（Operator Overloading）。比如：

#rect[
  ```py
  class Point:
    def __init__(self, x, y):
      self.x = x
      self.y = y

    def __add__(self, other): # 对应 +
      return Point(self.x + other.x, self.y + other.y)

    def __str__(self): # 对应 str() 和 print()
      return f'({self.x}, {self.y})'

  p = Point(1, 2) + Point(3, 4) # 相当于 Point(1, 2).__add__(Point(3, 4))
  print(p) # 输出(4, 6)
  ```
]
