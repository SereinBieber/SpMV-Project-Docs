# 输入、测量与数据字典

## 来源与许可

上游 [eliazonta/SpMV 固定版本](https://github.com/eliazonta/SpMV/tree/97094d80f0956ac43f2232784e06a6e225a503af) 的 [MIT 许可](LICENSE.md) 和版权声明随代码保留。原始内核是 [src/sequential.c](src/sequential.c)，Git blob 为 `4f157b940834840478610e09d8d6f08d0eec2c7f`。主实验使用的输入文件与代码 SHA-256 见 [environment.json](results/local/environment.json)。上游两份样本没有单独标明更早的数据授权或采集者，本项目只说明直接来源，不将它们归为自行采集。

|文件|阶数|条目|其中显式零|上游 Git blob|
|---|---:|---:|---:|---|
|[arc130](data/arc130.mtx)|130|1,282|245|`728a4d58c0560d41cd80dde7fb87fce3ed9bef1c`|
|[cavity02](data/cavity02.mtx)|317|7,327|1,404|`60b6e323d7d5455de1a7a3fbbedb91d28669ee6c`|

两个文件采用简化三元组文本，首行是行数、列数、条目数，后续是从 1 编号的行、列和值。只支持随附格式。读取时保持每行内部顺序，重复列和显式零均保留。没有宣称兼容完整 Matrix Market 规范。

## 合成矩阵

在 [cpu/bench.c](cpu/bench.c) 内存中确定性生成。每次建矩阵重置 xorshift32 种子为 20261217，依次生成单精度向量、每行两个随机数和条目数值，生成的零矩阵值替换为 0.001。名称的 K 表示 1024。合成数据用于控制变量，没有充当真实应用样本。

|名称|阶数|行长|列号规则|
|---|---:|---|---|
|band4K、band64K、band512K|4096、65536、524288|16|从本行对角元素向右连续，越界回绕|
|scatter512K|524288|16|每行伪随机起点和奇数步长，按阶数取模|
|skew512K|524288|前 1/8 行长 100，其他行长 4|同带状|
|short512K|524288|4|同带状|
|wide128K|131072|64|同带状|

## CSV 字段与统计方法

- `bench.csv` 中 m、n、nnz 表示行、列和存储条目数。zeros 为显式零数，maxrow 为最大行长。sample 是轮次，order 是轮内的执行顺序。seconds 是 reps 次内核调用的合计秒数。每批预热一次，首次出现时校准重复次数。Windows 用 QueryPerformanceCounter，其他平台用 omp_get_wtime。分区、加载和逐行校验不计入内核时间。
- setup_us 是同一分区重复计算 200 次的单次平均微秒值。imbalance 是最重块条目数除以平均数。V2 用连续整行、余数分给前几个线程的模型估算，并非实测各线程耗时。V3、V4 直接使用预划边界。max_abs_error 为最大逐行绝对误差，checksum 为输出总和。验收条件为逐行绝对误差 ≤ 1e-6 + 1e-5 × Σ|aᵢⱼxⱼ|。
- `summary.csv` 先计算每批 1000 × seconds / reps，再取九批中位数 median_ms。q1_ms、q3_ms 用包含端点的四分位数，iqr_pct 是两者差值占中位数的百分比。speedup_V0 和 speedup_V1 分别以两种串行实现为基准，step 是相邻版本时间比，scaling 是同版本相对 1 线程的时间比，均为参照时间除以当前时间。
- 设 z 为存储项数，Q = 8z + 4(m+1) + 4m + 4n。MiB = Q / 2²⁰，stored_pct = 100z / (mn)，intensity = 2z / Q。GFLOPs 和 effective_GBs 分别用 2z 和 Q 除以单次秒数再除以 10⁹。Q 近似每个数组走一遍。实际主存事务及 Cache 命中率没有用计数器测量。
- `roof.csv` 和 `calibration.csv` 给出三数组与计算标定原始值及中位数。三数组使用 2²⁴ 个单精度元素每数组，两读一写。计算基准每线程 64 路、150 万轮，每路每轮两次浮点操作。ridge = 计算吞吐量 / 三数组带宽。汇总列 roof_GFLOPs 取计算参考值和三数组带宽乘强度中的较小者。roof_ratio 为实测吞吐量与此值的比，允许大于一。
- `read.csv` 与 `read_summary.csv` 来自独立补充程序 [cpu/read.c](cpu/read.c)。两数组合计 1 至 128 MiB，每批共读 256 MiB。图中第二条线用四线程 128 MiB 只读中位数。两条线是不同访存方式的经验参照，均不代表 DRAM 硬件峰值。
- `kernels.vec` 为 GCC 的成功向量化诊断，`kernels.asm` 为目标文件反汇编。serial.vec、openmp.vec 可能为空，表示此选项未输出成功向量化信息。SIMD 分支的确切指令取决于本机编译器和 CPU。

## 查阅资料

[Netlib 压缩行格式](https://netlib.org/utk/people/JackDongarra/etemplates/node373.html) · [GCC 优化级别](https://gcc.gnu.org/onlinedocs/gcc/Optimize-Options.html) · [OpenMP 循环调度](https://www.openmp.org/spec-html/5.1/openmpsu48.html) · [OpenMP SIMD](https://www.openmp.org/spec-html/5.2/openmpse60.html) · [处理器规格](https://www.intel.com/content/www/us/en/products/sku/196449/intel-core-i710510u-processor-8m-cache-up-to-4-90-ghz/specifications.html) · [Roofline 论文](https://doi.org/10.1145/1498765.1498785)
