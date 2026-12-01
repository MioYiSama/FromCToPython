以下以Windows为例。macOS和Linux通常已经自带Python（命令为`python3`），也可以从官网下载安装。

1. 下载Python安装文件（选择最新版本的#quote[Windows installer (64-bit)]，国内镜像中对应的文件名为`python-3.x.x-amd64.exe`）

  - 官网：#link("https://www.python.org/downloads/windows/")

  - 国内镜像：#link("https://mirrors.aliyun.com/python-release/windows/")

2. 打开下载好的文件

#image("../图片/python-file.png")

3. 勾选下方的#quote[Add python.exe to PATH]，点击#quote[Install Now]

#image("../图片/python-setup.png", width: 50%)

4. 等待安装完成

#image("../图片/python-installing.png", width: 50%)

5. 点击#quote[Close]完成安装（可选：点击#quote[#emoji.shield Disable path length limit]#footnote[Windows操作系统默认限制了文件路径的长度不能超过260个字符，该选项可以禁用这个限制，推荐点击]）

#image("../图片/python-finish.png", width: 50%)

6. 打开终端，运行`python --version`，如果输出了Python的版本号，说明安装成功

注：截图中的版本号可能与你下载的版本不同，安装步骤是一样的。本教程中的部分语法（如`match`）需要Python 3.10及以上版本。
