我们知道，成功打开文件之后，代码的最后必须关闭文件。但是假如这之间出现了异常，就会导致程序直接终止，无法执行关闭文件的代码。因此我们需要用`finally`确保不论有没有异常都关闭文件：

#rect[
  ```py
  f = open('1.txt', encoding='utf-8')

  try:
    print(f.read())
  finally:
    f.close()
  ```
]

从中我们可以发现，文件对象有一个特点：必须同时有获取资源（打开文件）和释放资源（关闭文件）的操作，并且释放资源的操作不应该被异常打断。这时就可以用`with`简化代码逻辑：

#rect[
  ```py
  with open('1.txt', encoding='utf-8') as f:
    print(f.read())
  # 离开with代码块时，文件会被自动关闭
  ```
]

`with`后面的对象被称作#quote[*上下文管理器*]（Context Manager）。
不论`with`代码块是正常结束，还是因为异常而中断，`with`都能确保资源被正确释放。

一个`with`语句也可以同时管理多个对象：

#rect[
  ```py
  with (
    open('in.txt', encoding='utf-8') as fin,
    open('out.txt', 'w', encoding='utf-8') as fout,
  ): # 这种带括号的写法需要Python 3.10及以上版本
    fout.write(fin.read())
  ```
]
