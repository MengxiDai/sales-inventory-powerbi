# 发布包使用说明

发布用文件夹为工作区中的 `wwi-portfolio-release`，压缩包为 `WWI_Portfolio_GitHub_Ready.zip`。原项目与原 staging 文件夹保留。

## 包含内容

- 英文 README：业务问题、四页功能、已核对指标、技术方法和局限。
- PBIX：Inventory、Purchasing、Sales、Customers 四页。
- 四页截图和静态 PDF。
- 四段静音 MP4：页面导航、CSV 导出、低库存流程运行和客户页预览；另有两张 GIF 动态预览直接展示在 README 中。
- 五份正式 SQL 脚本、数据来源许可、输入/输出 CSV 样例。
- 指标、复现步骤、自动化重建说明、证据覆盖和验收说明。

## 发布前查看

1. 先打开 README，点击四页 PDF 和演示片段，确认展示内容。
2. 解压发布包，把**解压后的文件和文件夹**上传到 GitHub 仓库根目录。直接上传 ZIP 只会得到一个压缩包，GitHub 不会替你展开，也不会把里面的 README 显示为仓库首页。
3. GitHub 上再次检查 README 的图片、PDF和视频链接。

发布仓库：[MengxiDai/sales-inventory-powerbi](https://github.com/MengxiDai/sales-inventory-powerbi)。本说明随发布包提供，当前在线内容以仓库的最新提交为准。

## 范围说明

原始录像保存在原项目 `.local/recordings/`，不在发布包中。录屏演示版经过剪辑、静音和压缩；客户片段展示页面外观，不声称演示了筛选或钻取。

Power Automate Desktop 的两个流程原来保存在本机。发布包提供重建说明和真实 CSV 输出样例，没有可导入的流程解决方案。SharePoint 云流程作为后续扩展，不能写成已经完成。

数据是虚构历史样本，2016 年只有截至 5 月的记录。README 不添加未经核对的币种，也不把源 LineProfit 写成公司净利润。
