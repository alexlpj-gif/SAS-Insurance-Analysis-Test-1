/* 建立商品對照格式 */
PROC FORMAT;
  VALUE $ prod_fmt
    'A' = '終身壽險'
    'B' = '定期壽險'
    'C' = '投資型'
    'D' = '醫療險';
  VALUE $ ch_fmt
    'AG' = '業務員'
    'BK' = '銀行'
    'TM' = '電銷';
RUN;

/* 建立保單資料 */
DATA insurance_sales;
  INPUT policy_id $ product $ channel $ premium age gender $ month;
  DATALINES;
P001 A AG 25000 35 M 1
P002 B BK  8000 28 F 1
P003 C AG 50000 45 M 1
P004 A TM 20000 52 F 2
P005 B AG  9000 31 M 2
P006 C BK 60000 48 F 2
P007 A AG 22000 39 M 3
P008 D TM 12000 29 F 3
P009 B BK  7500 26 M 3
P010 C AG 55000 50 F 3
P011 A BK 28000 41 M 4
P012 D AG 15000 33 F 4
P013 B TM  6500 27 M 4
P014 C BK 62000 55 F 4
P015 D AG 13000 36 M 5
;
  FORMAT product $prod_fmt. channel $ch_fmt.;
RUN;

/* 確認資料 */
PROC PRINT DATA=insurance_sales;
  TITLE '壽險保單原始資料';
RUN;

/* 各商品保費統計 */
PROC MEANS DATA=insurance_sales SUM MEAN N MAXDEC=0;
  CLASS product;
  VAR premium;
  FORMAT product $prod_fmt.;
  TITLE '各商品保費統計';
RUN;

/* 各通路件數佔比 */
PROC FREQ DATA=insurance_sales;
  TABLES channel / NOCUM;
  FORMAT channel $ch_fmt.;
  TITLE '各通路件數分佈';
RUN;

/* 商品保費排名 */
PROC SQL;
  SELECT put(product, $prod_fmt.) AS 商品,
         COUNT(*) AS 件數,
         SUM(premium) AS 總保費,
         ROUND(MEAN(premium), 1) AS 平均保費
  FROM insurance_sales
  GROUP BY product
  ORDER BY 總保費 DESC;
QUIT;
