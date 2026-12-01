#import "../../lib.typ": None, table_align, SeeAlso

=== 打开和关闭文件

#table(
  align: table_align(rows: (0,), columns: (0,)),
  columns: (15%, 40%, 45%),
  table.header([操作], [C], [Python]),
  [打开文件],
  [
    ```c
    FILE* f = fopen("1.txt", "r");
    FILE* f = fopen("1.txt", "w");
    ```
  ],
  [
    ```py
    f = open('1.txt', 'r', encoding='utf-8')
    f = open('1.txt', 'w', encoding='utf-8')
    ```
  ],

  [关闭文件],
  [
    ```c
    fclose(f);
    ```
  ],
  [
    ```py
    f.close()
    ```
  ],
)

常用的打开模式与C语言的`fopen`基本相同：

#table(
  align: center + horizon,
  columns: 2,
  table.header([模式], [含义]),
  [`'r'`], [读取（默认），文件不存在时抛出`FileNotFoundError`],
  [`'w'`], [写入，文件存在时会*清空*原有内容，不存在时创建文件],
  [`'a'`], [追加，在文件末尾写入],
  [`'b'`], [二进制模式，与其他模式组合使用，如`'rb'`、`'wb'`],
  [`'+'`], [同时读写，与其他模式组合使用，如`'r+'`],
)

注：

- 打开文本文件时建议总是指定`encoding='utf-8'`，否则Python会使用操作系统的默认编码（在中文Windows上通常是GBK），可能导致乱码或`UnicodeDecodeError`

- 实际使用中更推荐用`with`语句打开文件，这样不需要手动关闭文件，#SeeAlso(l: <With>, name: "章节")

=== 读取文件

#table(
  align: table_align(rows: (0,), columns: (0, 1)),
  columns: (20%, 20%, 20%, 40%),
  table.header([方法], [功能], [举例], [结果]),
  [
    ```py
    read()
    ```
  ],
  [读取全部内容],
  [
    ```py
    f.read()
    ```
  ],
  [
    ```py
    '123\n456\n789\n'
    ```
  ],

  [
    ```py
    readline()
    ```
  ],
  [读取一行内容],
  [
    ```py
    f.readline()
    ```
  ],
  [
    ```py
    '123\n'
    ```
  ],

  [
    ```py
    readlines()
    ```
  ],
  [按行读取全部内容],
  [
    ```py
    f.readlines()
    ```
  ],
  [
    ```py
    ['123\n', '456\n', '789\n']
    ```
  ],
)

文件对象本身也是可迭代对象，用`for`遍历文件即可逐行读取，并且不需要一次性把整个文件读入内存：

#rect[
  ```py
  for line in f:
    print(line.strip()) # 去掉行尾的换行符
  ```
]

=== 文件写入

#table(
  align: table_align(rows: (0,), columns: (0, 1)),
  columns: (20%, 20%, 20%, 40%),
  table.header([方法], [功能], [举例], [结果]),
  [
    ```py
    write(s)
    ```
  ],
  [写入字符串s#footnote[不会自动添加换行符。也可以使用`print(..., file=f)`向文件中输出内容]],
  [
    ```py
    f.write('Hello')
    ```
  ],
  [
    ```
    Hello
    ```
  ],

  [
    ```py
    writelines(lines)
    ```
  ],
  [写入多个字符串#footnote[同样不会自动添加换行符]],
  [
    ```py
    f.writelines([
      '123\n',
      '456\n',
      '789\n'
    ])
    ```
  ],
  [
    ```
    123
    456
    789
    ```
  ],
)
