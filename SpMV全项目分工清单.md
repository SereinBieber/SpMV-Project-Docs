# SpMV 课程项目全文件分工

原始压缩包共有 71 个文件，按相对路径统计，含空文件和演示目录中的副本。A 收纳 35 个，B 收纳 36 个。每个文件只放一次，两个包解压到同一空目录可还原原项目目录。以下分工供两人核对，提交时按实际撰写与复测情况署名。

| 类别 | A | B |
|---|---:|---:|
| 课程新增或修改的 C、头文件和 Python 脚本 | 7 | 7 |
| 其余课程配置、文档与实验结果 | 14 | 15 |
| 原仓库沿用文件，负责核对来源与兼容性 | 10 | 5 |
| GitHub 材料 | 4 | 0 |
| 总说明、报告两种格式、演示包 | 0 | 9 |
| 合计 | 35 | 36 |

## 哪些适合两人共同完成

| 文件 | A 的部分 | B 的部分 | 文件放置 |
|---|---|---|---|
| SpMV/cpu/bench.c | main 入口、矩阵读取和生成、版本调用、团队设置、正确性测试、预热和计时 | measure 中的分区开销、最重分区与平均负载之比，核对 V3、V4 调用 | A |
| SpMV/cpu/lab.h | Matrix 结构、计时与通用接口 | 均衡内核和标定接口 | A |
| SpMV/analyze.py | 核对批次、单次时间、基线和相邻加速比 | 汇总统计、线程扩展、吞吐量、负载和 Roofline | B |
| SpMV/figures.py | 运行时间、加速比两图的内容与数据 | 绘图实现、线程扩展、规模、缓存、负载和 Roofline 图 | B |
| SpMV/DATA.md 和 SpMV/README.md | 输入来源、基线、构建测试 | 指标、性能结果及局限 | 前者 A，后者 B |
| SpMV/results/local/bench.csv 和 summary.csv | V0 至 V2 与复算 | V3、V4 与性能分析 | A，保留完整记录 |
| GitHub/course.patch | 汇总课程变更 | 核对进阶部分 | A，补丁不重复计作开发 |
| 课程报告 DOCX 和 PDF | 第 1 章，2.1、2.2、2.4、3.1 至 3.4、4.1、4.8、5.1，图 2 至 4，表 1、2、4 至 7 | 2.3、2.5、2.6、3.5、4.2 至 4.7、5.2，图 1、5 至 9，表 3、8 至 10，整合导出 | B，双方各核对第 6 章和引用 |

课程 CPU 实验入口位于 cpu/bench.c。src/main.c 和 src/parallel/main.cu 均是上游原有入口，应保留上游署名。若共享文件实际由一人编写、另一人复核，请分别标注编写与复核。自动生成的 CSV、诊断文件、图表及程序按实验与生成过程记录贡献。

## 上传范围

- 核心仓库使用下方标为“课程变更”的路径。在指定上游版本 97094d80f0956ac43f2232784e06a6e225a503af 的 Fork 中，去掉路径最前面的 SpMV/，从仓库根目录放入。A 先提交，B 从同一分支更新后再提交。完整构建需要两部分。
- 已有的 SpMV-A.zip 和 SpMV-B.zip 正好对应这两个清单中的课程变更。若只提交核心仓库，直接使用这两个小包即可。不要再叠加 course.patch。
- 资料仓库可收录 GitHub 材料、演示说明与分工。报告按课程要求提交 PDF，Word 留作编辑。公开前检查个人信息。整个分包不应直接上传到核心仓库。
- 两人共同修改同一个文件时，先同步前一人的提交，再编辑自己负责的部分并提交。保留真实修改记录，避免用整份文件覆盖对方的修改。

## 全部文件清单

### A 包 · 35 个文件

**课程变更（21）**

- `SpMV/.gitattributes`
- `SpMV/.github/workflows/parallel.yml`
- `SpMV/.gitignore`
- `SpMV/DATA.md`
- `SpMV/OPENMP.md`
- `SpMV/README.upstream.md`
- `SpMV/build.py`
- `SpMV/cpu/bench.c`
- `SpMV/cpu/lab.h`
- `SpMV/include/openmp.h`
- `SpMV/results/local/bench.csv`
- `SpMV/results/local/environment.json`
- `SpMV/results/local/figures/01_runtime.png`
- `SpMV/results/local/figures/02_speedup.png`
- `SpMV/results/local/figures/flow.png`
- `SpMV/results/local/openmp.vec`
- `SpMV/results/local/serial.vec`
- `SpMV/results/local/summary.csv`
- `SpMV/run.py`
- `SpMV/src/openmp.c`
- `SpMV/test/test_openmp.c`

**沿用上游（10）**

- `SpMV/.github/workflows/sequential.yml`
- `SpMV/LICENSE.md`
- `SpMV/Makefile`
- `SpMV/data/arc130.mtx`
- `SpMV/data/cavity02.mtx`
- `SpMV/include/parser.h`
- `SpMV/include/sequential.h`
- `SpMV/src/main.c`
- `SpMV/src/sequential.c`
- `SpMV/test/test_serial.c`

**项目资料（4）**

- `GitHub/PR.md`
- `GitHub/course.patch`
- `GitHub/openmp-pr.patch`
- `GitHub/提交指南.md`

### B 包 · 36 个文件

**课程变更（22）**

- `SpMV/.github/workflows/cpu.yml`
- `SpMV/README.md`
- `SpMV/analyze.py`
- `SpMV/cpu/kernels.c`
- `SpMV/cpu/read.c`
- `SpMV/cpu/roof.c`
- `SpMV/figures.py`
- `SpMV/requirements.txt`
- `SpMV/results/local/calibration.csv`
- `SpMV/results/local/figures/03_scaling.png`
- `SpMV/results/local/figures/04_size.png`
- `SpMV/results/local/figures/05_roofline.png`
- `SpMV/results/local/figures/06_cache.png`
- `SpMV/results/local/figures/07_balance.png`
- `SpMV/results/local/figures/arch.png`
- `SpMV/results/local/kernels.asm`
- `SpMV/results/local/kernels.vec`
- `SpMV/results/local/read.csv`
- `SpMV/results/local/read_summary.csv`
- `SpMV/results/local/roof.csv`
- `SpMV/sweep.py`
- `SpMV/verify.py`

**沿用上游（5）**

- `SpMV/include/parallel.cuh`
- `SpMV/include/utils.cuh`
- `SpMV/src/parallel/main.cu`
- `SpMV/src/parallel/parallel.cu`
- `SpMV/test/test_cuda.cu`

**项目资料（9）**

- `README.md`
- `SpMV课程设计报告.docx`
- `SpMV课程设计报告.pdf`
- `Windows-demo/COPYING.MinGW-w64-runtime.txt`
- `Windows-demo/LICENSE.md`
- `Windows-demo/data/arc130.mtx`
- `Windows-demo/data/cavity02.mtx`
- `Windows-demo/demo.cmd`
- `Windows-demo/spmv.exe`

