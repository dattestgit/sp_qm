  
  
  
  
  
-- D04P1020  
-- <Summary>  
---- D04/Thống kê phân tích/ Truy vấn chi tiết công nợ phải trả  
-- <Param>  
----   
-- <Return>  
----   
-- <Reference>  
----   
-- <History>  
---- Create on 30/3/2018 by TUYETMY (ID ): Dịch chuyển báo cáo chi tiết công nợ phải trả lên màn hình DAF  
----   
---- Modified on 17/06/2019 by NGUYENLUAN(ID 120560): Thêm cột tài khoản đối ứng trên lưới (CorAccountID)  
---- Modified on 12/10/2020 by by HAN (ID 142563): Bổ sung check box Hiển thị cột quy đổi  
---- Modified on 01/12/2020 by by MINH TAI: Sua loi dinh dang ngay  
---- Modified on 13/09/2022 by by Tuyen (ID 248917): Bo sung dk groupID <> 15  
---- Modified on 10/08/2023 by THAONGUYEN (261103): Bo sung @IsDetailAccount  
---- Modified on 05/10/2923 by TRUNGKIEN (263089): Mo rong kieu du lieu cua Description  
-- <Example>  
--- EXEC D04P1020 value['pUserID'], value['vDivisionID'], value['vTranMonthFr'], value['vTranYearFr'],value['vTranMonthTo'],value['vTranYearTo'], value['voptPeriod'], value['voptInvoiceDate'], value['voptVoucherDate'], value['voptExpireDate'], value['vRep
--ortDateFrom'], value['vReportDateTo'], value['vCurrencyID'], value['vAccountFrID'],  value['vAccountToID'],value['vObjectTypeID'], value['vObjectFromID'], value['vObjectToID'],value['vGroup1'], value['vGroup2'],value['vGroup1Data'], value['vGroup2Data'], 
--value['vTotalGroup'], value['vTotalReport'], value['vBaseCurrency'], value['vYTD'], value['vShowDetail'], ''  
ALTER PROCEDURE D04P1020  
(   
  @UserID AS varchar(20),   
  @DivisionID AS varchar(20) ,  
  @FromMonth AS int,  
  @FromYear  AS int,  
  @ToMonth AS int,  
  @ToYear  AS int,  
  @TypeD AS TINYINT,   
  @IsInvoiceDate as tinyint,  
  @IsVoucherDate as tinyint,   
  @IsExpireDate as tinyint, -- 0: In theo ky ; 1: ngay hoa don ; 2: ngay chung tu ; 3: ngay dao han  
  @FromDate AS varchar(30),  
  @ToDate AS varchar(30),  
  @CurrencyID AS varchar(20),  
  @FromAccountID AS varchar(20),  
  @ToAccountID AS varchar(20),  
  @ObjectTypeID AS varchar(20),  
  @FromObjectID AS varchar(20),  
  @ToObjectID AS varchar(20),  
  @Group1 AS varchar(20),     
  @Group2 AS varchar(20),    
  @BalanceGroup1 AS tinyint,   
  @BalanceGroup2 AS tinyint,   
  @IsSumGroup1  AS tinyint,    
  @IsSumGroup2 as tinyint,    
  @IsBaseCurrency AS tinyint,           
  @IsYTD AS tinyint,                             
  @ShowCorAccountID AS tinyint,     
  @strFindObjectID varchar(8000)='',  
  @Mode tinyint = 0, -- 1 dung cot ; 0 --- load luoi  
  @DisplayConverted tinyint = 1,  
  @IsDetailAccount TINYINT = 0  ---- Checkbox Chi tiet theo tai khoan con: 1 = check, 0 = uncheck  
)  
  
   
AS   
SET NOCOUNT ON  
  
IF @Mode = 1  
BEGIN   
 DECLARE @DataFormatConverted NVARCHAR(2) = N'', @BaseCurrencyID AS VARCHAR(20) = ''  
 DECLARE @D90_ConvertedDecimals TINYINT = 0, @ExchangeRateDecimals TINYINT, @ReportingCurrencyDecimals TINYINT, @DecimalPlaces TinyInt = 0  
 ---- Lay @BaseCurrencyID  
 SELECT @BaseCurrencyID = BaseCurrencyID, @D90_ConvertedDecimals = D90_ConvertedDecimals, @ExchangeRateDecimals = ExchangeRateDecimals FROM D91T0025 WITH(NOLOCK)
  
 SELECT @DecimalPlaces = DecimalPlaces FROM D91T0010 WITH(NOLOCK) WHERE CurrencyID = CASE WHEN @CurrencyID = '%' THEN @BaseCurrencyID ELSE @CurrencyID END  
  
  
 SELECT @DataFormatConverted = CASE WHEN @CurrencyID = @BaseCurrencyID OR @CurrencyID = '%' THEN 'N' + CONVERT(NVARCHAR(1), @D90_ConvertedDecimals) ELSE 'N' + CONVERT(NVARCHAR(1), @DecimalPlaces) END  
  
  CREATE TABLE #StructTable  
    (  
  Level   TINYINT,   
    ParentNodeID  VARCHAR(50),  
    CaptionID  VARCHAR(50),  
    CaptionName  NVARCHAR(500),  
    FieldName  VARCHAR(50),  
    Length   INT,      
    DataType   VARCHAR(50),  
    ControlType  VARCHAR(50),  
    DisplayOrder  INT IDENTITY(1, 1),  
    DataFormat  VARCHAR(50),  
    Expression  VARCHAR(1000),  
    DefaultValues VARCHAR(1000),  
    SumFooter  VARCHAR(50),  
    IsHide   TINYINT DEFAULT(0),  
    DatatypeServer VARCHAR(50)  
    )  
 --(ID:120560 - Xu ly check vao checkbox In chi tiet theo but toan(tab 2))  
 IF(@ShowCorAccountID=1)   
 BEGIN  
  INSERT INTO #StructTable (Level, ParentNodeID, CaptionID, CaptionName, FieldName, Length, DataType,  ControlType,  DataFormat, Expression, DefaultValues,SumFooter,IsHide, DatatypeServer)  
  VALUES (0, '', 'General', N'Chứng từ', 'General',  NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'General', 'VoucherNo', N'Số', 'VoucherNo',  150, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (1, 'General', 'VoucherDate', N'Ngày', 'VoucherDate', 80, 'D', 'T', '', '', '','0',0,'DATETIME'),  
    (0, '', 'Ref', N'Hóa đơn', 'Ref', NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'Ref', 'RefNo', N'Số', 'RefNo', 100, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (1, 'Ref', 'RefDate', N'Ngày', 'RefDate', 80, 'D', 'T', '', '', '','0',0,'DATETIME'),  
    (1, 'Ref', 'DueDate', N'Ngày đáo hạn', 'DueDate', 100, 'D', 'T', '', '', '','0',0,'DATETIME'),  
    (1, 'Ref', 'Description', N'Diễn giải', 'Description', 300, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (1, 'Ref', 'AccountID', N'Tài khoản', 'AccountID', 100, 'S', 'T', '', '', '', '0', 0, 'VARCHAR(50)'),  
    (1, 'Ref', 'CorAccountID', N'TK đối ứng', 'CorAccountID', 100, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),-- Them cot tai khoan doi ung   
    (0, '', 'CurrencyID', N'Loại tiền', 'CurrencyID', 80, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (0, '', 'Debit', N'Nợ', 'Debit',  NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'Debit', 'DebitOriginalAmount', N'Nguyên tệ', 'DebitOriginalAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)'),  
    (1, 'Debit', 'DebitConvertedAmount', N'Quy đổi', 'DebitConvertedAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)'),  
    (0, '', 'Credit', N'Có', 'Credit',  NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'Credit', 'CreditOriginalAmount', N'Nguyên tệ', 'CreditOriginalAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)'),  
    (1, 'Credit', 'CreditConvertedAmount', N'Quy đổi', 'CreditConvertedAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)')  
 END  
 ELSE  
 BEGIN  
  INSERT INTO #StructTable (Level, ParentNodeID, CaptionID, CaptionName, FieldName, Length, DataType,  ControlType,  DataFormat, Expression, DefaultValues,SumFooter,IsHide, DatatypeServer)  
  VALUES (0, '', 'General', N'Chứng từ', 'General',  NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'General', 'VoucherNo', N'Số', 'VoucherNo',  150, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (1, 'General', 'VoucherDate', N'Ngày', 'VoucherDate', 80, 'D', 'T', '', '', '','0',0,'DATETIME'),  
    (0, '', 'Ref', N'Hóa đơn', 'Ref', NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'Ref', 'RefNo', N'Số', 'RefNo', 100, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (1, 'Ref', 'RefDate', N'Ngày', 'RefDate', 80, 'D', 'T', '', '', '','0',0,'DATETIME'),  
    (1, 'Ref', 'DueDate', N'Ngày đáo hạn', 'DueDate', 100, 'D', 'T', '', '', '','0',0,'DATETIME'),  
    (1, 'Ref', 'Description', N'Diễn giải', 'Description', 300, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (1, 'Ref', 'AccountID', N'Tài khoản', 'AccountID', 100, 'S', 'T', '', '', '', '0', 0, 'VARCHAR(50)'),  
    (0, '', 'CurrencyID', N'Loại tiền', 'CurrencyID', 80, 'S', 'T', '', '', '','0',0,'NVARCHAR(250)'),  
    (0, '', 'Debit', N'Nợ', 'Debit',  NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'Debit', 'DebitOriginalAmount', N'Nguyên tệ', 'DebitOriginalAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)'),  
    (1, 'Debit', 'DebitConvertedAmount', N'Quy đổi', 'DebitConvertedAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)'),  
    (0, '', 'Credit', N'Có', 'Credit',  NULL, NULL, NULL, NULL, NULL, NULL,NULL,NULL,NULL),  
    (1, 'Credit', 'CreditOriginalAmount', N'Nguyên tệ', 'CreditOriginalAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)'),  
    (1, 'Credit', 'CreditConvertedAmount', N'Quy đổi', 'CreditConvertedAmount', 150, 'N', 'T', @DataFormatConverted, '', '','0',0,'DECIMAL(28, 8)')  
  
 END  
  
 --- ID: 142563: Ẩn các cột quy đổi nếu Uncheck Hiển thị các cột quy đổi  
   UPDATE  T1  
   SET   IsHide = 1  
   FROM  #StructTable T1  
   WHERE  FieldName IN ( 'DebitConvertedAmount',  
          'CreditConvertedAmount'  
          )  
   AND   @DisplayConverted = 0  
  
  
SELECT * FROM #StructTable  
END  
  
IF @Mode = 0  
BEGIN  
  
  
DECLARE  @DateTo DATETIME, @DateFrom DATETIME, @TypeID TINYINT  
SELECT @DateFrom  = CONVERT(DATETIME,LEFT(@FromDate,10),103)  
SELECT @DateTo  = CONVERT(DATETIME,LEFT(@ToDate,10),103)  
  
IF @Group1 = @Group2  
RETURN  
ELSE  
BEGIN  
  
IF @TypeD = 1  
 SET @TypeID = 0  
ELSE   
BEGIN  
 IF @IsInvoiceDate = 1  
  SET @TypeID = 1  
 IF @IsVoucherDate = 1  
  SET @TypeID = 2  
 IF @IsExpireDate = 1  
  SET @TypeID = 3  
END  
  
  
  
CREATE TABLE #D04P1020_DATA  
(  
 OrderNo Int,  
 GroupNo Int,  
 Level INT,  
 GroupID1 VARCHAR(50),  
 GroupName1 NVARCHAR(500),  
 Group1 NVARCHAR(1000),  
 GroupID2 VARCHAR(50),  
 GroupName2 NVARCHAR(500),  
 Group2 NVARCHAR(1000),  
 VoucherNo NVARCHAR(250),  
 VoucherDate DATETIME,  
 RefNo NVARCHAR(250),  
 RefDate DATETIME,  
 DueDate DATETIME,  
 Description NVARCHAR(2000),  
 CorAccountID VARCHAR(50),---Them tai khoan doi ung  
 DebitAccountID VARCHAR(50),  
 CreditAccountID VARCHAR(50),  
 ShowAccountID VARCHAR(200),  
 OriginalOpening DECIMAL(28,2),  
 ConvertedOpening DECIMAL(28,2),  
 OriginalDebit DECIMAL(28,2),  
 OriginalCredit DECIMAL(28,2),  
 ConvertedDebit DECIMAL(28,2),  
 ConvertedCredit DECIMAL(28,2),  
 DebitOriginalAmount DECIMAL(28,2),  
 CreditOriginalAmount DECIMAL(28,2),  
 DebitConvertedAmount DECIMAL(28,2),  
 CreditConvertedAmount DECIMAL(28,2),  
 OriginalClosing DECIMAL(28,2),  
 ConvertedClosing DECIMAL(28,2),  
 OriginalDebitYTD DECIMAL(28,2),  
 OriginalCreditYTD DECIMAL(28,2),  
 ConvertedDebitYTD DECIMAL(28,2),  
 ConvertedCreditYTD DECIMAL(28,2),  
 CreditOriginalOpening DECIMAL(28,2),  
 DebitOriginalOpening DECIMAL(28,2),  
 CreditConvertedOpening DECIMAL(28,2),  
 DebitConvertedOpening DECIMAL(28,2),  
 CreditOriginalClosing DECIMAL(28,2),  
 DebitOriginalClosing DECIMAL(28,2),  
 CreditConvertedClosing DECIMAL(28,2),  
 DebitConvertedClosing DECIMAL(28,2),  
 G1OriginalDebitOpening DECIMAL(28,2),  
 G1OriginalCreditOpening DECIMAL(28,2),  
 G1ConvertedDebitOpening DECIMAL(28,2),  
 G1ConvertedCreditOpening DECIMAL(28,2),  
 G1OriginalDebit DECIMAL(28,2),  
 G1ConvertedDebit DECIMAL(28,2),  
 G1OriginalCredit DECIMAL(28,2),  
 G1ConvertedCredit DECIMAL(28,2),  
 G1OriginalDebitClosing DECIMAL(28,2),  
 G1OriginalCreditClosing DECIMAL(28,2),  
 G1ConvertedDebitClosing DECIMAL(28,2),  
 G1ConvertedCreditClosing DECIMAL(28,2),  
 G1OriginalDebitYTD DECIMAL(28,2),  
 G1ConvertedDebitYTD DECIMAL(28,2),  
 G1OriginalCreditYTD DECIMAL(28,2),  
 G1ConvertedCreditYTD DECIMAL(28,2),  
 G2OriginalDebitOpening DECIMAL(28,2),  
 G2OriginalCreditOpening DECIMAL(28,2),  
 G2ConvertedDebitOpening DECIMAL(28,2),  
 G2ConvertedCreditOpening DECIMAL(28,2),  
 G2OriginalDebit DECIMAL(28,2),  
 G2ConvertedDebit DECIMAL(28,2),  
 G2OriginalCredit DECIMAL(28,2),  
 G2ConvertedCredit DECIMAL(28,2),  
 G2OriginalDebitClosing DECIMAL(28,2),  
 G2OriginalCreditClosing DECIMAL(28,2),  
 G2ConvertedDebitClosing DECIMAL(28,2),  
 G2ConvertedCreditClosing DECIMAL(28,2),  
 G2OriginalDebitYTD DECIMAL(28,2),  
 G2ConvertedDebitYTD DECIMAL(28,2),  
 G2OriginalCreditYTD DECIMAL(28,2),  
 G2ConvertedCreditYTD DECIMAL(28,2),  
 VTimeCaption1 NVARCHAR(500),  
 ETimeCaption1 NVARCHAR(500),  
 DivisionID VARCHAR(50),  
 DivisionName NVARCHAR(500),  
 CurrencyID VARCHAR(50),  
 CompanyName NVARCHAR(500),  
 CompanyStreet NVARCHAR(500),  
 CompanyPhone NVARCHAR(500),  
 CompanyFax NVARCHAR(500),  
 AccountID VARCHAR(50)  
)  
  
Exec D04P0020 @UserID, @DivisionID, @FromMonth, @FromYear, @ToMonth, @ToYear, @TypeID, @DateFrom, @DateTo, @CurrencyID, @FromAccountID, @ToAccountID, @ObjectTypeID,@FromObjectID,@ToObjectID,@Group1,@Group2,@BalanceGroup1 ,@BalanceGroup2 ,@IsSumGroup1, @IsSumGroup2 , @IsBaseCurrency, @IsYTD ,@ShowCorAccountID,'', @StrFindObjectID, 1, 0, '', '', '', '', @IsDetailAccount  
  
  
--- INSERT G1 INFORMATION  
INSERT INTO #D04P1020_DATA (OrderNo, GroupNo, Level, GroupID1, GroupName1, VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
SELECT 1 as OrderNo, 0 as GroupNo, 1 as Level, GroupID1, GroupName1, GroupID1 + ' : ' + GroupName1, CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  
  ( SELECT GroupID1, GroupName1 , CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1,  
   ROW_NUMBER() OVER (PARTITION BY GroupID1 ORDER BY Level) AS RowNo  
   FROM #D04P1020_DATA  
  ) AS Sub  
   WHERE RowNo = 1  
  
--- INSERT G2 INFORMATION  
INSERT INTO #D04P1020_DATA (OrderNo,GroupNo, Level, GroupID1, GroupName1, GroupID2, GroupName2, Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
SELECT 1 as OrderNo,1 as GroupNo, 2 as Level, GroupID1, GroupName1, GroupID2, GroupName2, GroupID2 + ' : ' + GroupName2, CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  
  ( SELECT GroupID1, GroupName1, GroupID2, GroupName2, CompanyName, CompanyStreet , CompanyFax, CompanyPhone,VTimeCaption1,  
  ROW_NUMBER() OVER (PARTITION BY GroupID1, GroupID2 ORDER BY Level) AS RowNo  
   FROM #D04P1020_DATA   
  ) AS Sub  
   WHERE Sub.RowNo = 1 AND GroupID2 IS NOT NULL  
  
  
-- INSERT SUMMARY GROUP2:   
  INSERT INTO #D04P1020_DATA (OrderNo, GroupNo,  Level, GroupID1, GroupName1, GroupID2, GroupName2,DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount, Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone,VTimeCaption1  )  
  SELECT 1 as OrderNo,1 as GroupNo,  4 as Level, GroupID1, GroupName1, GroupID2, GroupName2,   
    MAX(G2OriginalDebitOpening) , MAX(G2ConvertedDebitOpening) , MAX(G2OriginalCreditOpening) ,MAX(G2ConvertedCreditOpening),   
    N'Tồn đầu kỳ' as Description, CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  FROM #D04P1020_DATA  
  WHERE GroupID2 IS NOT NULL  
  GROUP BY GroupID1, GroupName1, GroupID2, GroupName2,  CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo, Level, GroupID1, GroupName1, GroupID2, GroupName2,DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount, Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo, 1 as GroupNo, 5 as Level, GroupID1, GroupName1, GroupID2, GroupName2,   
    MAX(G2OriginalDebit) , MAX(G2ConvertedDebit) , MAX(G2OriginalCredit) ,MAX(G2ConvertedCredit),   
    N'Cộng phát sinh' as Description, CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  FROM #D04P1020_DATA  
  WHERE GroupID2 IS NOT NULL  
  GROUP BY GroupID1, GroupName1, GroupID2, GroupName2,  CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  
  INSERT INTO #D04P1020_DATA (OrderNo,Groupno, Level, GroupID1, GroupName1, GroupID2, GroupName2,DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount, Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo,1 as GroupNo, 6 as Level, GroupID1, GroupName1, GroupID2, GroupName2,   
    MAX(G2OriginalDebitClosing) , MAX(G2ConvertedDebitClosing) , MAX(G2OriginalCreditClosing) ,MAX(G2ConvertedCreditClosing),   
    N'Tồn cuối kỳ' as Description, CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  FROM #D04P1020_DATA  
  WHERE GroupID2 IS NOT NULL  
  GROUP BY GroupID1, GroupName1, GroupID2, GroupName2,  CompanyName, CompanyStreet, CompanyFax, CompanyPhone, VTimeCaption1  
  
  
------ -- INSERT SUMMARY GROUP1: @BalanceLevel1  -- 0: Nợ hoặc có, 1: Cả hai  
IF @IsSumGroup1 = 1  
BEGIN  
 IF @BalanceGroup1 = 0  
 BEGIN  
  INSERT INTO #D04P1020_DATA (OrderNo, GroupNo,Level, GroupID1, GroupName1, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo,2 as GroupNo, 7 as Level, GroupID1, GroupName1,   
    (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)>= 0 THEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) ELSE CONVERT(DECIMAL(28,8), 0) END) AS DebitOriginalAmount,   
    (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) >= 0 THEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) ELSE CONVERT(DECIMAL(28,8), 0) END) AS DebitConvertedAmount,   
    (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)< 0 THEN ABS(SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)) ELSE CONVERT(DECIMAL(28,8), 0) END) AS CreditOriginalAmount,   
    (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) < 0 THEN ABS(SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount)) ELSE CONVERT(DECIMAL(28,8), 0) END) AS CreditConvertedAmount,   
    N'Tồn đầu kỳ' AS VoucherNo,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 4  
  GROUP BY GroupID1, GroupName1, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  INSERT INTO #D04P1020_DATA (OrderNo, GroupNo, Level, GroupID1, GroupName1, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo, 2 as GroupNo, 8 as Level, GroupID1, GroupName1,   
    SUM(DebitOriginalAmount), SUM(DebitConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount),  
    N'Cộng phát sinh' as VoucherNo,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 5  
  GROUP BY GroupID1, GroupName1, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo, Level, GroupID1, GroupName1, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo,2 as GroupNo, 9 as Level, GroupID1, GroupName1,   
    (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)>= 0 THEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) ELSE CONVERT(DECIMAL(28,8), 0) END) AS DebitOriginalAmount,   
    (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) >= 0 THEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) ELSE CONVERT(DECIMAL(28,8), 0) END) AS DebitConvertedAmount,   
    (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)< 0 THEN ABS(SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)) ELSE CONVERT(DECIMAL(28,8), 0) END) AS CreditOriginalAmount,   
    (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) < 0 THEN ABS(SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount)) ELSE CONVERT(DECIMAL(28,8), 0) END) AS CreditConvertedAmount,   
   N'Tồn cuối kỳ' AS VoucherNo,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level  =6  
  GROUP BY GroupID1, GroupName1, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
 END  
 ELSE  
 BEGIN  
  INSERT INTO #D04P1020_DATA (OrderNo, GroupNo,Level, GroupID1, GroupName1, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo,2 as GroupNo, 7 as Level, GroupID1, GroupName1, SUM(DebitOriginalAmount), SUM(DebitConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount), N'Tồn đầu kỳ' AS VoucherNo,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 4  
  GROUP BY GroupID1, GroupName1, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  INSERT INTO #D04P1020_DATA (OrderNo, GroupNo, Level, GroupID1, GroupName1, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo, 2 as GroupNo, 8 as Level, GroupID1, GroupName1, SUM(DebitOriginalAmount), SUM(DebitConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount),N'Cộng phát sinh' as VoucherNo,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 5  
  GROUP BY GroupID1, GroupName1, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo, Level, GroupID1, GroupName1, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 1 as OrderNo,2 as GroupNo, 9 as Level, GroupID1, GroupName1, SUM(DebitOriginalAmount), SUM(DebitConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount), N'Tồn cuối kỳ' AS VoucherNo,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level  =6  
  GROUP BY GroupID1, GroupName1, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
 END  
END  
  
  
---- INSERT SUMMARY PAGE   
IF @IsSumGroup2 = 1   
BEGIN  
 IF @BalanceGroup2 = 0 -- 0: no hoac co ; 1: ca 2  
 BEGIN  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo, Level, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 2 as OrderNo,0 as GroupNo, 10 AS LEVEL,   
   (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) >= 0 THEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) ELSE CONVERT(DECIMAL(28,8),0) END) AS DebitOriginalAmount,   
   (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) >= 0 THEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) ELSE CONVERT(DECIMAL(28,8), 0) END) AS DebitConvertedAmount,   
   (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) < 0 THEN ABS(SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)) ELSE CONVERT(DECIMAL(28,8),0) END) AS CreditOriginalAmount,   
   (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) < 0 THEN ABS(SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount)) ELSE CONVERT(DECIMAL(28,8), 0) END) AS CreditConvertedAmount,   
   N'Tồn đầu kỳ' AS Description,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 7  
  GROUP BY CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  INSERT INTO #D04P1020_DATA (OrderNo,Groupno,Level,  DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 2 as OrderNo,0 as GroupNo, 11 AS LEVEL,    
   SUM(DebitOriginalAmount), SUM(DebitConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount),  
   N'Tổng cộng' as VoucherNo,  N'Cộng phát sinh' AS Description,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 8  
  GROUP BY CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo,Level,  DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 2 as OrderNo, 0 as GroupNo, 12 AS LEVEL,  
   (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) >= 0 THEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) ELSE CONVERT(DECIMAL(28,8),0) END) AS DebitOriginalAmount,   
   (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) >= 0 THEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) ELSE CONVERT(DECIMAL(28,8), 0) END) AS DebitConvertedAmount,   
   (CASE WHEN SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount) < 0 THEN ABS(SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount)) ELSE CONVERT(DECIMAL(28,8),0) END) AS CreditOriginalAmount,   
   (CASE WHEN SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount) < 0 THEN ABS(SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount)) ELSE CONVERT(DECIMAL(28,8), 0) END) AS CreditConvertedAmount,   
   N'Tồn cuối kỳ' AS Description,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 9  
  GROUP BY CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
 END  
 ELSE  
 BEGIN  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo, Level, DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 2 as OrderNo,0 as GroupNo, 10 AS LEVEL, SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount), SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount), N'Tồn đầu kỳ' AS Description,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 7  
  GROUP BY CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  INSERT INTO #D04P1020_DATA (OrderNo,Groupno,Level,  DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,VoucherNo, Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 2 as OrderNo,0 as GroupNo, 11 AS LEVEL,  SUM(DebitOriginalAmount), SUM(DebitConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount),N'Tổng cộng' as VoucherNo,  N'Cộng phát sinh' AS Description,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 8  
  GROUP BY CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  
  
  INSERT INTO #D04P1020_DATA (OrderNo,GroupNo,Level,  DebitOriginalAmount,DebitConvertedAmount,CreditOriginalAmount,CreditConvertedAmount,Description, CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1 )  
  SELECT 2 as OrderNo, 0 as GroupNo, 12 AS LEVEL,SUM(DebitOriginalAmount) - SUM(CreditOriginalAmount), SUM(DebitConvertedAmount) - SUM(CreditConvertedAmount), SUM(CreditOriginalAmount), SUM(CreditConvertedAmount), N'Tồn cuối kỳ' AS Description,  CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
  FROM  #D04P1020_DATA  
  WHERE Level = 9  
  GROUP BY CompanyName, CompanyStreet , CompanyFax, CompanyPhone, VTimeCaption1  
 END  
END  
  
  
SELECT   
 OrderNo ,  
 GroupNo ,  
 Level ,  
 GroupID1 ,  
 GroupName1,  
 Group1 ,  
 GroupID2,  
 GroupName2,  
 Group2 ,  
 VoucherNo ,  
 VoucherDate ,  
 RefNo ,  
 RefDate ,  
 DueDate,  
 Description ,  
 CorAccountID,--Them tai khoan doi ung  
 DebitAccountID ,  
 CreditAccountID ,  
 ShowAccountID ,  
 CASE WHEN OriginalOpening  = 0 THEN NULL ELSE OriginalOpening END AS OriginalOpening,  
 CASE WHEN ConvertedOpening = 0 THEN NULL ELSE ConvertedOpening END AS ConvertedOpening,  
 CASE WHEN OriginalDebit = 0 THEN NULL ELSE OriginalDebit END AS OriginalDebit ,  
 CASE WHEN OriginalCredit = 0 THEN NULL ELSE OriginalCredit END AS OriginalCredit ,  
 CASE WHEN ConvertedDebit = 0 THEN NULL ELSE ConvertedDebit END AS ConvertedDebit ,  
 CASE WHEN ConvertedCredit = 0 THEN NULL ELSE ConvertedCredit END AS ConvertedCredit ,  
 CASE WHEN DebitOriginalAmount = 0 THEN NULL ELSE DebitOriginalAmount END AS DebitOriginalAmount ,  
 CASE WHEN CreditOriginalAmount = 0 THEN NULL ELSE CreditOriginalAmount END AS CreditOriginalAmount ,  
 CASE WHEN DebitConvertedAmount = 0 THEN NULL ELSE DebitConvertedAmount END AS DebitConvertedAmount,  
 CASE WHEN CreditConvertedAmount = 0 THEN NULL ELSE CreditConvertedAmount END AS CreditConvertedAmount,  
 CASE WHEN OriginalClosing = 0 THEN NULL ELSE OriginalClosing END AS OriginalClosing,  
 CASE WHEN ConvertedClosing = 0 THEN NULL ELSE ConvertedClosing END AS ConvertedClosing,  
 CASE WHEN OriginalDebitYTD = 0 THEN NULL ELSE OriginalDebitYTD END AS OriginalDebitYTD,  
 CASE WHEN OriginalCreditYTD = 0 THEN NULL ELSE OriginalCreditYTD END AS OriginalCreditYTD ,  
 CASE WHEN ConvertedDebitYTD = 0 THEN NULL ELSE ConvertedDebitYTD END AS ConvertedDebitYTD ,  
 CASE WHEN ConvertedCreditYTD = 0 THEN NULL ELSE ConvertedCreditYTD END AS ConvertedCreditYTD ,  
 CASE WHEN CreditOriginalOpening = 0 THEN NULL ELSE CreditOriginalOpening END AS CreditOriginalOpening,  
 CASE WHEN DebitOriginalOpening = 0 THEN NULL ELSE DebitOriginalOpening END AS DebitOriginalOpening,  
 CASE WHEN CreditConvertedOpening = 0 THEN NULL ELSE CreditConvertedOpening END AS CreditConvertedOpening ,  
 CASE WHEN DebitConvertedOpening = 0 THEN NULL ELSE DebitConvertedOpening END AS DebitConvertedOpening ,  
 CASE WHEN CreditOriginalClosing = 0 THEN NULL ELSE CreditOriginalClosing END AS CreditOriginalClosing ,  
 CASE WHEN DebitOriginalClosing = 0 THEN NULL ELSE DebitOriginalClosing END AS DebitOriginalClosing,  
 CASE WHEN CreditConvertedClosing = 0 THEN NULL ELSE CreditConvertedClosing END AS CreditConvertedClosing ,  
 CASE WHEN DebitConvertedClosing = 0 THEN NULL ELSE DebitConvertedClosing END AS DebitConvertedClosing,  
 CASE WHEN G1OriginalDebitOpening = 0 THEN NULL ELSE G1OriginalDebitOpening END AS G1OriginalDebitOpening,  
 CASE WHEN G1OriginalCreditOpening = 0 THEN NULL ELSE G1OriginalCreditOpening END AS G1OriginalCreditOpening ,  
 CASE WHEN G1ConvertedDebitOpening = 0 THEN NULL ELSE G1ConvertedDebitOpening END AS G1ConvertedDebitOpening,  
 CASE WHEN G1ConvertedCreditOpening = 0 THEN NULL ELSE G1ConvertedCreditOpening END AS G1ConvertedCreditOpening ,  
 CASE WHEN G1OriginalDebit = 0 THEN NULL ELSE G1OriginalDebit END AS G1OriginalDebit,  
 CASE WHEN G1ConvertedDebit = 0 THEN NULL ELSE G1ConvertedDebit END AS G1ConvertedDebit,  
 CASE WHEN G1OriginalCredit = 0 THEN NULL ELSE G1OriginalCredit END AS G1OriginalCredit,  
 CASE WHEN G1ConvertedCredit = 0 THEN NULL ELSE G1ConvertedCredit END AS G1ConvertedCredit ,  
 CASE WHEN G1OriginalDebitClosing = 0 THEN NULL ELSE G1OriginalDebitClosing END AS G1OriginalDebitClosing ,  
 CASE WHEN G1OriginalCreditClosing = 0 THEN NULL ELSE G1OriginalCreditClosing END AS G1OriginalCreditClosing,  
 CASE WHEN G1ConvertedDebitClosing = 0 THEN NULL ELSE G1ConvertedDebitClosing END AS G1ConvertedDebitClosing,  
 CASE WHEN G1ConvertedCreditClosing = 0 THEN NULL ELSE G1ConvertedCreditClosing END AS G1ConvertedCreditClosing ,  
 CASE WHEN G1OriginalDebitYTD = 0 THEN NULL ELSE G1OriginalDebitYTD END AS G1OriginalDebitYTD ,  
 CASE WHEN G1ConvertedDebitYTD = 0 THEN NULL ELSE G1ConvertedDebitYTD END AS G1ConvertedDebitYTD ,  
 CASE WHEN G1OriginalCreditYTD = 0 THEN NULL ELSE G1OriginalCreditYTD END AS G1OriginalCreditYTD,  
 CASE WHEN G1ConvertedCreditYTD = 0 THEN NULL ELSE G1ConvertedCreditYTD END AS G1ConvertedCreditYTD ,  
 CASE WHEN G2OriginalDebitOpening = 0 THEN NULL ELSE G2OriginalDebitOpening END AS G2OriginalDebitOpening ,  
 CASE WHEN G2OriginalCreditOpening = 0 THEN NULL ELSE G2OriginalCreditOpening END AS G2OriginalCreditOpening,  
 CASE WHEN G2ConvertedDebitOpening = 0 THEN NULL ELSE G2ConvertedDebitOpening END AS G2ConvertedDebitOpening,  
 CASE WHEN G2ConvertedCreditOpening = 0 THEN NULL ELSE G2ConvertedCreditOpening END AS G2ConvertedCreditOpening ,  
 CASE WHEN G2OriginalDebit = 0 THEN NULL ELSE G2OriginalDebit END AS G2OriginalDebit,  
 CASE WHEN G2ConvertedDebit = 0 THEN NULL ELSE G2ConvertedDebit END AS G2ConvertedDebit,  
 CASE WHEN G2OriginalCredit = 0 THEN NULL ELSE G2OriginalCredit END AS G2OriginalCredit ,  
 CASE WHEN G2ConvertedCredit = 0 THEN NULL ELSE G2ConvertedCredit END AS G2ConvertedCredit ,  
 CASE WHEN G2OriginalDebitClosing  = 0 THEN NULL ELSE G2OriginalDebitClosing END AS G2OriginalDebitClosing,  
 CASE WHEN G2OriginalCreditClosing  = 0 THEN NULL ELSE G2OriginalCreditClosing END AS G2OriginalCreditClosing,  
 CASE WHEN G2ConvertedDebitClosing = 0 THEN NULL ELSE G2ConvertedDebitClosing END AS G2ConvertedDebitClosing,  
 CASE WHEN G2ConvertedCreditClosing = 0 THEN NULL ELSE G2ConvertedCreditClosing END AS G2ConvertedCreditClosing,  
 CASE WHEN G2OriginalDebitYTD = 0 THEN NULL ELSE G2OriginalDebitYTD END AS G2OriginalDebitYTD,  
 CASE WHEN G2ConvertedDebitYTD = 0 THEN NULL ELSE G2ConvertedDebitYTD END AS G2ConvertedDebitYTD ,  
 CASE WHEN G2OriginalCreditYTD  = 0 THEN NULL ELSE G2OriginalCreditYTD END AS G2OriginalCreditYTD,  
 CASE WHEN G2ConvertedCreditYTD  = 0 THEN NULL ELSE G2ConvertedCreditYTD END AS G2ConvertedCreditYTD,  
 VTimeCaption1 ,  
 ETimeCaption1 ,  
 DivisionID,  
 DivisionName ,  
 CurrencyID ,  
 CompanyName ,  
 CompanyStreet ,  
 CompanyPhone ,  
 CompanyFax,  
 AccountID    
FROM #D04P1020_DATA  
WHERE (VoucherNo IS NOT NULL OR RefNo IS NOT NULL OR Description IS NOT NULL)  
AND  GroupID1 NOT IN (SELECT AccountID FROM D90T0001 WITH(NOLOCK) WHERE GroupID = 15)   
ORDER BY OrderNo, GroupID1, GroupNo, GroupID2, Level, VoucherDate  
  
DROP TABLE #D04P1020_DATA  
  
END  
END  
SET NOCOUNT OFF  
  
  
  
