# 壽險商品業績分析 - SAS 練習 1

## 專案背景
模擬壽險公司商品推廣部的日常分析需求，使用 SAS Studio
對保單資料進行業績統計與通路分析。

## 使用工具
- SAS Studio (SAS OnDemand for Academics)
- PROC FORMAT / PROC MEANS / PROC FREQ / PROC SQL / PROC TABULATE

## 分析流程
1. 建立模擬保單資料集（15筆，涵蓋4種商品、3種通路）
2. 各商品保費統計（總保費、平均保費、件數）
3. 各通路件數佔比分析
4. 商品保費排名
5. 月別業績趨勢交叉分析

## 分析結果

### 1. 保單原始資料
![保單原始資料](output/01_raw_data.png)

### 2. 各商品保費統計
![各商品保費統計](output/02_product_stats.png)

### 3. 各通路件數分佈
![各通路件數分佈](output/03_channel_freq.png)

### 4. 商品保費排名
![商品保費排名](output/04_product_ranking.png)

## 主要發現
- 投資型商品總保費最高（227,000），平均客單價 56,750
- 業務員通路為主力通路，佔整體件數 46.67%
- 定期壽險件數多但客單價低，具升級銷售潛力

## 資料夾結構
- `code/` → SAS 程式碼
- `output/` → 分析結果截圖
