---
slug: "coding-adventure-solar-system-jie-du"
title: "Coding Adventure-Solar System 框架及大气渲染解读"
description: "\\[{\"source\":{\"position\":3,\"lines\":\\[\"float dir = float2(x,y);"
pubDate: "2025-02-08"
tags: ["游戏开发"]
heroImage: "../../assets/images/63450144_p0.png"
---

\[{"source":{"position":3,"lines":\["float dir = float2(x,y);

下面是 Desmos 中画出的 x、y 之间的关系：

![](\"/images/CodingAdventure太阳系框架解读/image-vzgm.png\")

由 float y = -2 \* uv.x + 1 知 y ∈ （-1,1） ，将 y 视为横坐标，x 视为纵坐标，即可发现 dir 的方向是（0-180°）

预计算得到的 Texture ：

![](\"/images/CodingAdventure太阳系框架解读/image-dcan.png\")

### 渲染大气

```auto\"
struct appdata {"]},"target":{"position":3,"lines":["float dir = float2(x,y);
```

下面是 Desmos 中画出的 x、y 之间的关系：

![\\"image-vzgm.png\\"](\"/images/CodingAdventure太阳系框架解读/image-vzgm.png\")

由 float y = -2 \* uv.x + 1 知 y ∈ （-1,1） ，将 y 视为横坐标，x 视为纵坐标，即可发现 dir 的方向是（0-180°）

预计算得到的 Texture ：

![](\"/images/CodingAdventure太阳系框架解读/image-dcan.png\")

### 渲染大气

```auto\"
struct appdata {"]},"type":"CHANGE"}]
```