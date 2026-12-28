# 基于 CSR 的 SpMV CPU 性能优化

计算机组成原理课程设计 · 项目资料仓库

本仓库用于集中管理课程项目的实验数据、结果图表、项目报告及组员分工记录。核心代码、构建脚本和测试程序在独立的 Fork 仓库中维护。

## 1. 项目介绍

稀疏矩阵向量乘法（Sparse Matrix-Vector Multiplication，SpMV）是科学计算中的基础运算。本项目基于开源串行 CSR 实现，使用 C、GCC 和 OpenMP，在单机 CPU 环境下开展编译优化、多线程并行、负载均衡及 SIMD 向量化实验，并结合不同矩阵规模、稀疏结构和线程数的测试结果，分析缓存、访存带宽与并行效率对性能的影响。

### 项目仓库

- **[核心代码仓库（Fork · course-cpu 分支）](https://github.com/SereinBieber/SpMV-Optimization/tree/course-cpu)**：课程优化代码、构建及运行说明、正确性测试。
- [原始开源仓库（eliazonta/SpMV）](https://github.com/eliazonta/SpMV)：项目上游来源。
- [基线版本](https://github.com/eliazonta/SpMV/tree/97094d80f0956ac43f2232784e06a6e225a503af)：课程实验采用的固定上游版本，代码沿用 MIT 许可证。

## 2. 优化方案

| 版本 | 优化方法 | 主要内容 |
| --- | --- | --- |
| V0 | 原始串行基线 | 使用上游串行内核，`-O0` 编译 |
| V1 | GCC 编译优化 | 使用同一串行内核，`-O3` 编译 |
| V2 | OpenMP 多线程并行 | 按行静态划分任务 |
| V3 | 负载均衡 | 根据 CSR 行指针及累计存储项数划分连续行块 |
| V4 | SIMD 向量化 | 在 V3 基础上对较长行启用 SIMD 归约 |

实验覆盖 9 组矩阵（2 组上游样本、7 组合成矩阵），并比较 1、2、4、8 线程配置。评价指标包括运行时间、加速比、GFLOPS、估算有效带宽、负载均衡程度及正确性误差。

## 3. 实验结果概览

以下为归档实验中四组较大矩阵的单次内核耗时中位数（ms）。V0、V1 为串行，V2–V4 固定使用 4 线程。

| 矩阵 | V0 | V1 | V2 | V3 | V4 |
| --- | ---: | ---: | ---: | ---: | ---: |
| band512K | 28.474 | 7.603 | 4.162 | 4.059 | 4.271 |
| scatter512K | 43.782 | 19.738 | 8.572 | 8.890 | 8.898 |
| skew512K | 24.915 | 9.439 | 8.696 | 4.093 | 4.662 |
| wide128K | 23.656 | 9.119 | 4.061 | 3.848 | 3.343 |

其中，偏斜矩阵 `skew512K` 在负载均衡后运行时间明显下降；宽行矩阵 `wide128K` 在 SIMD 优化后进一步加速，V4 相对 V0 约为 7.08 倍，相对 V1 约为 2.73 倍。不同优化的收益随输入结构而变化，并非所有矩阵都适合使用全部优化。

![不同优化版本的运行时间](results/local/figures/01_runtime.png)

![Roofline 性能分析](results/local/figures/05_roofline.png)

带宽及算术强度采用逻辑数据流量估算，Roofline 使用微基准测得的经验参考值，不代表直接测量的 DRAM 流量或硬件峰值。详细测量方法见数据说明与项目报告。

## 4. 项目资料索引

| 材料 | 内容 |
| --- | --- |
| [项目报告（PDF）](SpMV课程设计报告.pdf) | 完整课程设计报告 |
| [报告源文件（Word）](SpMV课程设计报告.docx) | 可编辑报告 |
| [数据说明（DATA.md）](DATA.md) | 输入来源、矩阵参数、测量方法、指标定义及参考资料 |
| [原始实验数据](results/local/bench.csv) | 各版本及线程配置的计时记录 |
| [性能汇总表](results/local/summary.csv) | 中位数、加速比、吞吐量等统计指标 |
| [实验环境](results/local/environment.json) | 硬件、软件及实验记录 |
| [带宽与计算标定](results/local/calibration.csv) | Roofline 参考数据 |
| [缓存工作集扫描](results/local/read_summary.csv) | 不同工作集大小的读取性能 |
| [全部实验资料](results/local/) | 原始数据、统计结果、编译诊断及图表 |
| [项目分工说明](项目分工说明.md) | 组员任务安排及协作说明 |
| [详细分工清单](SpMV全项目分工清单.md) | 文件、实验与报告章节的任务分配 |

### 实验图表

| 图表 | 链接 |
| --- | --- |
| 系统结构与优化流程 | [结构图](results/local/figures/arch.png) · [流程图](results/local/figures/flow.png) |
| 运行时间与加速比 | [运行时间](results/local/figures/01_runtime.png) · [加速比](results/local/figures/02_speedup.png) |
| 线程扩展性与矩阵规模 | [线程扩展](results/local/figures/03_scaling.png) · [规模对比](results/local/figures/04_size.png) |
| 体系结构与负载分析 | [Roofline](results/local/figures/05_roofline.png) · [缓存分析](results/local/figures/06_cache.png) · [负载均衡](results/local/figures/07_balance.png) |

## 5. 小组分工

| 成员 | 主要负责方向 |
| --- | --- |
| 辛铉（A） | 串行基线与编译优化（V0、V1）、OpenMP 并行（V2）、基础实验框架、计时与正确性复核、核心仓库整合及上游 PR 材料 |
| 杨小琪（B） | 负载均衡（V3）、SIMD（V4）、带宽与缓存实验、Roofline 分析、性能图表及报告整合 |

以上为小组任务分工，具体完成与复核情况以实际修改、实验记录及仓库提交历史为准。双方共同参与结果核对及报告审核。

## 6. 实验复现与参考资料

完整编译、测试、实验运行及绘图步骤见 [核心代码仓库 README](https://github.com/SereinBieber/SpMV-Optimization/blob/course-cpu/README.md)。本资料仓库保存归档结果，重新运行的计时可能随 CPU、编译器、供电及操作系统调度而变化。

主要参考资料：[CSR 存储格式](https://netlib.org/utk/people/JackDongarra/etemplates/node373.html)、[GCC 优化选项](https://gcc.gnu.org/onlinedocs/gcc/Optimize-Options.html)、[OpenMP 循环调度](https://www.openmp.org/spec-html/5.1/openmpsu48.html)、[OpenMP SIMD](https://www.openmp.org/spec-html/5.2/openmpse60.html)、[Roofline 模型论文](https://doi.org/10.1145/1498765.1498785)。更多引用及数据来源见项目报告和 [DATA.md](DATA.md)。

原始代码来源及许可证见 [上游 MIT 许可证](https://github.com/eliazonta/SpMV/blob/97094d80f0956ac43f2232784e06a6e225a503af/LICENSE.md)。
