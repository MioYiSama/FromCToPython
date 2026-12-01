#import "../../lib.typ": Line

Python的第三方库可以在#link("https://pypi.org")[PyPI]（Python Package Index）上查找。要想*安装*第三方库，可以在终端中运行以下命令：

#rect[
  ```bash
  pip install 库名
  ```
]

比如，有一个专门用于发起网络请求的库：requests，要想安装它就可以运行：

#rect[
  ```bash
  pip install requests
  ```
]

然后就可以在代码中*使用*这个库：

#rect[
  ```py
  import requests # 导入
  r = requests.get('https://www.baidu.com') # 请求baidu.com
  print(r.text) # 输出网页内容
  ```
]

注：如果电脑上安装了多个版本的Python，`pip`命令不一定对应当前使用的Python。此时可以改用`python -m pip install 库名`，确保库被安装到正确的Python中。

#Line

由于Python的第三方库的下载网站位于国外，访问速度会受到限制。可以在终端中运行下面的命令，将下载网站改为国内的镜像网站：

#rect[
  ```bash
  pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple
  ```
]

#Line

不同的项目可能需要同一个库的不同版本。为了避免冲突，可以为每个项目创建一个独立的*虚拟环境*（Virtual Environment）：

#rect[
  ```bash
  # 在当前文件夹中创建名为.venv的虚拟环境
  python -m venv .venv

  # 激活虚拟环境（Windows）
  .venv\Scripts\activate
  # 激活虚拟环境（macOS/Linux）
  source .venv/bin/activate
  ```
]

激活虚拟环境后，用`pip`安装的库只会安装到这个虚拟环境中。
