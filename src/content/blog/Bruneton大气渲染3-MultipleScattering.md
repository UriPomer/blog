---
slug: "bruneton-yu-ji-suan-da-qi-xuan-ran-unityban-dai-ma-yue-du-yu-yuan-li-li-jie-3"
title: "Bruneton 预计算大气渲染#3 —— MultipleScattering"
description: "**辐照度**（Irradiance）E 定义为从**半球**内各方向入射到点 P 上、乘以入射角余弦并对立体角积分后的辐射度"
pubDate: "2025-05-05"
heroImage: "../../assets/images/tilak-baloni-Sl-eQC0vNa0-unsplash__1_.jpg"
---

\[{"source":{"position":200,"lines":\["}

**辐照度**（Irradiance）E 定义为从**半球**内各方向入射到点 P 上、乘以入射角余弦并对立体角积分后的辐射度

![](\"/images/Bruneton大气渲染3-MultipleScattering/PixPin_2025-05-02_16-17-30.jpg\")

cosθ=ωz​ 是方向 ω 与法线方向的夹角余弦。dω=sin⁡θ dθ dϕ 是立体角微元

注意这里第一个循环是 j<SAMPLE\_COUNT / 2，是九十度，其实是上半球积分

GetScattering函数：

-   一阶散射因为比较“简单”，把大气分子（Rayleigh）和气溶胶（Mie）分开存、分开算，再乘相位函数，精度高且贴图小。
    
-   多阶散射因为数据量大，直接把“密度×相位”结果烘焙到一个 3D 贴图里，运行时直接查表。
    

```
"]},"target":{"position":200,"lines":["}
```

**辐照度**（Irradiance）E 定义为从**半球**内各方向入射到点 P 上、乘以入射角余弦并对立体角积分后的辐射度

![](\"/images/Bruneton大气渲染3-MultipleScattering/PixPin_2025-05-02_16-17-30.jpg\")

cosθ=ωz​ 是方向 ω 与法线方向的夹角余弦。dω=sin⁡θ dθ dϕ 是立体角微元

注意这里第一个循环是 j<SAMPLE\_COUNT / 2，是九十度，其实是上半球积分

GetScattering函数：

-   一阶散射因为比较“简单”，把大气分子（Rayleigh）和气溶胶（Mie）分开存、分开算，再乘相位函数，精度高且贴图小。
    
-   多阶散射因为数据量大，直接把“密度×相位”结果烘焙到一个 3D 贴图里，运行时直接查表。
    

```
"]},"type":"CHANGE"},{"source":{"position":228,"lines":["}
```

# ComputeMultipleScattering

## 理论

这一步的核心是在视线方向 ω 上，对“沿射线**每一点 q** 处的散射贡献”做一次一维积分，这个散射贡献已经在ComputeScatteringDensity函数中计算完了。

![](\"/images/Bruneton大气渲染3-MultipleScattering/PixPin_2025-05-03_18-23-40.jpg\")

## 入口函数

```
#pragma kernel ComputeMultipleScattering"]},"target":{"position":228,"lines":["}
```

# ComputeMultipleScattering

## 理论

这一步的核心是在视线方向 ω 上，对“沿射线**每一点 q** 处的散射贡献”做一次一维积分，这个散射贡献已经在ComputeScatteringDensity函数中计算完了。

![](\"/images/Bruneton大气渲染3-MultipleScattering/PixPin_2025-05-03_18-23-40.jpg\")

## 入口函数

```
#pragma kernel ComputeMultipleScattering"]},"type":"CHANGE"}]
```