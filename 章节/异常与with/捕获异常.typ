有的时候，我们不希望程序遇到异常就终止执行；还有的时候我们希望由我们自己来处理异常，而不是让Python自行处理。这时就需要在代码中主动捕获异常。

语法如下：

#rect[
  ```py
  try:
    代码块 # 可能出现异常的代码
  except 异常类型1 as 变量名: # 捕获异常类型1，执行代码块
    代码块
  except 异常类型2 as 变量名: # 捕获异常类型2，执行代码块
    代码块
  except (异常类型3, 异常类型4) as 变量名: # 捕获异常类型3或4，执行代码块
    代码块
  else: # try的代码块没有出现异常时，执行该代码块
    代码块
  finally: # 不论有没有出现异常，最后都会执行该代码块
    代码块
  ```
]

其中：

- #quote[`as 变量名`]可以省略。如果写了，变量就是捕获到的异常对象，可以通过`str(变量名)`或`print(变量名)`得到错误消息

- #quote[`异常类型`]也可以省略，表示捕获任何异常。但这样会把代码中的错误也一并#quote[吞掉]，不利于发现问题，因此一般至少写成`except Exception:`

- 捕获某个异常类型时，也会捕获它的子类。比如`except Exception:`可以捕获几乎所有的异常

- `else`和`finally`均可以省略

举例：

#rect[
  ```py
  def f(x, y):
    return x / y

  try:
    f('1', 1)
    f(1, 0)
  except ZeroDivisionError:
    print('出现了除数为0的错误')
  except TypeError as e:
    print('出现了类型错误:', e)
  except (RuntimeError, ValueError):
    print('无法运行代码')
  finally:
    print('Done')
  ```
]

运行结果：

#rect[
  ```
  出现了类型错误: unsupported operand type(s) for /: 'str' and 'int'
  Done
  ```
]

由于`f('1', 1)`抛出了异常，`try`代码块中后面的`f(1, 0)`不会被执行。
