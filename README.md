一个用纯qml实现的仿网易云音乐桌面应用的项目，版本是Qt6


# 截图
![](attachment/e961752b4d0307d2302fe3986237d764.png)
![](attachment/64c63adc5a00d34b755a4cabff5faebd.png)
![](attachment/1de144755972ce019c1ffa16a456b02b.png)
![](attachment/dfaef160de0adcefa4e8b3f9e6b134e2.png)
![](attachment/1cce3d3490c6c38447f1f5e274447a95.png)
![](attachment/9cd9f71f5a8334591b45e043fb324998.png)
![](attachment/847446cc978c670df0ea9e5c1515222c.png)

# 右页
## 标题搜索栏
用gradient，两层嵌套的Rectangle实现内部和框体渐变效果
## 热搜
Flickable， 注意调整ScrollBar
还有Qt6的qml是有自带的padding的
## 主页面StackView
默认子页面都是StackView的大小， 然后用push切换页面

富文本可以直接用html格式写
## 首页面
### 轮播图
第一种方法，六个矩形，然后轮换图片，clip=true即可
第二种方法，ListView，删除第一个图片，把第一个图片加到最后面，然后后面的图片都会往前顶，这样也能做， 然后图片的x值发生变化， 所以加个NumberAnimation即可（ListView的removeDisplaced），下面的小圆点进行位置大小的变化即可（可以用栈保存位置和大小）
### 官方歌单
渐变Gradient，在鼠标移入移出时改变渐变的颜色即可
### grid布局
可以改变x来实现左右滑动， 如果内容多的话
1. `Grid` 会按自身宽度自动换行
2. 每个 item 的宽度和 `spacing` 算下来，**一行正好只能放 2 个**
3. `listModel` 一共 12 个元素
4. 所以就会变成 **6 行 × 2 列**
5. 外层 `singerRect` 开了 `clip: true`
6. 你通过改 `singerGrid.x`，把整个 Grid 左右平移
7. 平移距离刚好等于“半页宽”，于是看起来就像翻页
##  设置页面
### 选择器
Flow，设置各个子模块的高度即可点击后跳转到响应位置
### 点击选择框
ComboBox， 修改indiCator和contentItem，popup
### 勾选框
矩形嵌套文本， 点击之后颜色切换， 显示√即可
### 单选框
RadioButton，可以添加style
放到同一个ButtonGrou（互斥组中）
### 自定义快捷键
TextField，修改KeyPressed更改框内快捷键显示
### 滚动条
修改Slider
### 桌面歌词渲染
左半区和右半区分别用shader渲染
将渐变投射到文字上
描边可以用大一个像素的文字覆盖来做
# 登录页
popup
## 二维码动画
并行进行的NumberAnimation，包括x， y， 缩放
## ColorOverlay
把overLay放到image外面， 可以防止Image effect无限调用自己然后崩溃
使用这个盖在原图上方，可以进行鼠标进入或退出时颜色的转换
还有enter后可以调整透明度，这是一般软件都有的美观ui

很多都是enter， anchor， exit， mouseArea
# 下侧播放
# 全局单例
main中注册， 添加qmldir，单例qml  pragma Singleton