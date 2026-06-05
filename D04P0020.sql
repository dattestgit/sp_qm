  
  
  
  
  
  
  
  
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- 
 
-- <Summary>  
---- Xuat du lieu tao bao cao chi tiet no phai thu dang 1 (V.390)  
-- <Param>  
----   
-- <Return>  
----   
-- <Reference>  
---- D04/ Bao cao/ Chi tiet cong no phai tra - D04F0020  
-- <History>  
---- Created by Hoang thien Huong  
--- Created Date Unknow  
---- Modified on  28/12/2004 by: Nguyen Binh Minh  
---- Modified on  Bo sung phan nhom theo doi tuong: D04N0010(@p1,@p2,@opt=0: max,1: min)  
---- Modified on  23/06/2005 by Nguyen Binh Minh: Bo sung mot so thong tin tai D91  
---- Modified on  08/12/2005 by Nguyen Binh Minh: Bo sung ghi chu ItemName  
---- Modified on  14/12/2005 by Nguyen Binh Minh: Neu @ShowAccountID=1 hien thi dien giai chi tiet  
---- Modified on  26/06/2006 by Nguyen Binh Minh: Bo sung nhom dieu kien doi tuong phai theo ca loai doi tuong  
---- Modified on Nguyen Hoang Tuan (3 Oct 2006) Them truong TK doi ung  
---- Modified on Nguyen Binh Minh on 10/10/2006: Sua loi khong in duoc do thieu TK doi ung khi khong chon dieu kien hien thi tai khoan doi ung  
---- Modified on 20/08/2007 by Tang Le Nguyen: Them @strFindObjectID ho tro cho tinh nang tim kiem theo tung doi tuong  
---- Modified on  21/11/2007 by Nguyen Binh Minh: Chi nhom theo ItemName trong truong hop hien thi chi tiet  
---- Modified on  05/12/2007 by Tang Le Nguyen: Them gruopName101, groupname201 la ten tieng anh cua tai khoan khi chon tieu thuc in "Tai khoan "   
---- Modified on 26/02/2008 by Nguyen Binh Minh: Bo sung in theo ngay dao han  
---- Modified on 29/09/2008 by Bui Huu Le: Bo sung thêm truong ChiefAccountantName,DirectorName  
---- Modified on 19/01/2009 by Le Thi Thu Hien : Where truong hop Original <> 0 ma Converted =0  
---- Modified on 17/04/2009 by Le Thi Thu Hien : Order  by theo BatchID  
---- Modified on 01/09/2009 by Le Thi Thu Hien : Bo sung LCNo  
---- Modified on 13/01/2010 by Le Thi Thu Hien : khong bo nhung phieu co so phat sinh trong ky  
---- Modified on 06/09/2010 by Le Thi Thu Hien : Sua loi ObjectTypeID khi in nhieu gia tri  
---- Modified on 07/03/2011 by Tran Thanh phuong Bo sung GroupName1U, GroupName2U  
---- Modified on 02/12/2011 by Ngo thi Huan: bo sung DivisionID va DivisionName (ID 44825)  
---- Modified on 03/01/2012 by Le Thi Ni: Chuyen Unicode (ID 44073)  
---- Modified on 23/01/2013 by Thi Hiep (ID 53944): Xem du lieu Archive (@IncludeArchivedData)  
---- Modified on 26/03/2013 by Le Thi Ni (ID 55302): Fix loi Unicode truong Description bi sai font (sua lai Description NVARCHAR(500))  
---- Modified on 17/10/2013 by Tuyen Nguyen (ID 60533): Bo sung WITH (NOLOCK)   
---- Modified on 16/01/2014 by Phuong Thao (ID 59115): Bo sung Du an, hang muc  
---- Modified on 11/06/2014 by Van Tam (ID 62188): Tang do dai RefNo va Serial len 100  
---- Modified on 11/07/2014 by Dinh Thang (ID 66943 ): Them dieu kien group by theo truong OrdinaryNo  
---- Modified on 17/11/2014 by Hai Dang (ID 70586): Bo sung Dinh nghia du lieu POVoucherNo  
---- Modified on 24/07/2015 by PHUONGTHAO (ID 76701): Bo sung doan delete nhung du lieu ko hop le len bao cao  
---- Modified on 09/09/2015 by Thi Yen (ID 76363): Bo sung thong tin Company, group1, group2, booking vao bao cao  
---- Modified on 14/09/2015 by HIEN DUY (ID 79741): Chinh sua dieu kien xoa du lieu khong hop le  
---- Modified on 04/04/2016 by Thanh Long (ID 85914): Sua lai chuoi @Str80 thanh Nvarchar(4000) do dang de Varchar(8000) nen + cac bien @@VTimeCaption1, @VTimeCaption2 se bi loi font Unicode  
---- Modified on 13/05/2016 by THITHU (ID 86355): Bo sung truong so to khai DeclarationNo  
---- Modified on 06/12/2016 by Nhu Han (ID 92936): Bo sung tra du lieu tu Store  
---- Modified on 04/01/2017 by Hoang Anh (ID 94490): Nang field Notes tai bang #D04P0020_CT len NVarchar(500)  
---- Modified on 30/03/2018 by TUYETMY (ID 107178): Bo sung do du lieu vao bang #D04P1020_DATA khi goi tu man hinh "Truy van chi tiet cong no phai tra" DAF  
---- Modified on 08/03/2019 by My Tien (ID 115757): Bo sung tieu thuc loc theo DebtManagerTypeID, DebtManagerID  
---- Modified on 18/06/2019 by NGUYENLUAN (ID 120560): Bo sung cot tai khoan doi ung CorAccountID khi select bang #D04T1020_DATA (dong 762,780)  
---- Modified on 28/08/2019 by Han Nguyen (122039 ): Sua loi va Bo sung truong DTQLCN DebtManagerTypeID, DebtManagerID  
---- Modified on 08/05/2020 by My Tien (137529 ): Bo sung truong luy ke AccumulatedAmount  
---- Modified on 12/06/2020 by NGUYENLUAN (ID 140531): Ho tro bo sung 10 truong khoan muc cua khoan muc Ana01ID..Ana10ID khi in bao cao chi tiet cong no phai tra  
---- Modified on 01/06/2021 by MYLAI (163131): Bo sung dinh nghia du lieu nang cao 'OB'  
---- Modified on 30/11/2021 by MYLAI (206821): CONVERT(DECIMAL(28,4), ...Amount) khi loc, in  
---- Modified on 16/03/2021 by HOANGKHANH (223541): Bo sung dieu kien GroupID2 trong @strSQL50  
---- Modified on 21/05/2022 by DINHKHANH (235114): Bo sung dinh nghia du lieu nhom SIN  
---- Modified on 10/08/2023 by THAONGUYEN (261103): Bo sung @IsDetailAccount  
---- Modified on 05/10/2923 by TRUNGKIEN (263089): Mo rong kieu du lieu cua Description va ItemName  
---- Modified on 13/10/2023 by MYLAI (264299): Bo sung lay DivisionID theo phieu  
-- <Example>  
---- Exec D04P0020 'LEMONADMIN', 'TUONGAN', 12, 2011, 12, 2011, 0, '12/02/2011', '12/02/2011', '%', '%', '%', '%', '%', '%', '2', '1', 0, 0, 1, 1, 0, 0, 0, '', ''  
---- Select * from D04V0020 Where UserID = 'LEMONADMIN' Order by  GroupID1, GroupID2   
/*  
Exec D04P0020 'LEMONADMIN', 'TUONGAN', 12, 2011, 12, 2011, 0, '01/03/2012', '01/03/2012', '%', '%', '%', '%', '%', '%', '2', '1', 0, 0, 1, 1, 0, 0, 0, '', '', 0  
go  
 Select * from D04V0020 Where UserID = 'LEMONADMIN' Order by  GroupID1, GroupID2   
go  
  
Delete From D04V0020  Where UserID = 'LEMONADMIN'  
go  
  
*/  
  
  
CREATE PROCEDURE D04P0020  
(  
  @UserID AS varchar(20),   
  @DivisionID AS varchar(20) ,  
  @FromMonth AS int,  
  @FromYear  AS int,  
  @ToMonth AS int,  
  @ToYear  AS int,  
  @TypeD AS tinyint,    -- 0: khong tinh theo ngay; 1: ngay hoa don; 2: ngay hach toan; 3: ngay dao han  
  @FromDate AS datetime,  
  @ToDate AS datetime,  
  @CurrencyID AS varchar(20),  
  @FromAccountID AS varchar(20),  
  @ToAccountID AS varchar(20),  
  @ObjectTypeID AS varchar(20),  
  @FromObjectID AS varchar(20),  
  @ToObjectID AS varchar(20),  
  @Level1 AS varchar(20),     
  @Level2 AS varchar(20),    
  @BalanceLevel1 AS tinyint,   
  @BalanceLevel2 AS tinyint,   
  @IsSumLevel1  AS tinyint,    
  @IsSumLevel2 as tinyint,    
  @IsBaseCurrency AS tinyint,           
  @IsYTD AS tinyint,                             
  @ShowCorAccountID AS tinyint,     
  @strOrder AS varchar(100),  
  @strFindObjectID varchar(8000)='',  
  @CodeTable Tinyint = 0,  
  @IncludeArchivedData AS TINYINT = 0,  
  @DebtManagerTypeID as varchar (20) = '%',  
  @DebtManagerIDFrom as varchar (50) = '%',  
  @DebtManagerIDTo as varchar (50) = '%',  
  @ReportID AS Varchar(20) ='',  
  @IsDetailAccount TINYINT = 0  
)  
AS  
SET NOCOUNT ON  
  
DECLARE  @TimeMode varchar(1),  
   @PeriodFrom varchar(20),  
   @PeriodTo varchar(20),  
   @MonthYearFrom AS varchar(7) ,  
   @MonthYearTo   AS varchar(7) ,  
   @VTimeCaption1 AS Nvarchar(500),  
   @ETimeCaption1 AS Nvarchar(500),  
   @VTimeCaption2 AS Nvarchar(500),  
   @ETimeCaption2 AS Nvarchar(500),  
   @DirectorName AS Nvarchar(1000),  
   @ChiefAccountantName AS Nvarchar(1000),  
   @DivisionName AS Nvarchar(1000)  
  
DECLARE @U varchar(1)  
SET @U = Case When @CodeTable = 0 Then '' Else 'U' End  
-----------------LAY TRUONG TEN CONG TY, DIA CHI, DIEN THOAI, FAX  
DECLARE @CompanyName AS nvarchar(250)  
DECLARE @CompanyStreet AS nvarchar(500)  
DECLARE @CompanyPhone AS varchar(50)  
DECLARE @CompanyFax AS varchar(50)  
SELECT  @CompanyName =  CASE WHEN @CodeTable = 0 THEN ISNULL(CompanyName,'') ELSE ISNULL(CompanyNameU,'') END,   
  @CompanyStreet = CASE WHEN @CodeTable = 0 THEN ISNULL(CompanyStreet,'') ELSE ISNULL(CompanyStreetU,'') END,  
  @CompanyPhone =  CompanyPhone,  
  @CompanyFax = CompanyFax  
FROM  D91V0016 WITH (NOLOCK)  
WHERE   DivisionID = @DivisionID   
  
------------------->>Lay truong Giam doc va ke toan truong------------------------  
SELECT  @DirectorName = CASE WHEN @CodeTable = 0 Then Isnull(DirectorName,'') Else Isnull(DirectorNameU,'') End,   
  @ChiefAccountantName = Case When @CodeTable = 0 Then Isnull(ChiefAccountantName,'') Else Isnull(ChiefAccountantNameU,'') End,   
  @DivisionName = Case When @CodeTable = 0 Then CompanyName ELse CompanyNameU End   
FROM  D91V0016  
WHERE   DivisionID = @DivisionID   
----------------------------------------<<  
  
IF @Typed <> 0 SET @TimeMode ='D'  
IF @Typed = 0    
BEGIN  
 SET @TimeMode ='P'  
 SET @PeriodFrom =right('0'+ltrim(str(@FromMonth)),2)+'/'+ltrim(str(@FromYear))  
 SET @PeriodTo =right('0'+ltrim(str(@ToMonth)),2)+'/'+ltrim(str(@ToYear))  
END  
  
Exec D91P4000 @FromDate,  
    @ToDate,  
    @PeriodFrom,  
    @PeriodTo,  
    @TimeMode,  
    @MonthYearFrom OUTPUT,  
    @MonthYearTo   OUTPUT,  
    @VTimeCaption1 OUTPUT,  
    @ETimeCaption1 OUTPUT,  
    @VTimeCaption2 OUTPUT,  
    @ETimeCaption2 OUTPUT,  
    0,  
    @CodeTable  
  
DECLARE  @LevelID1Sub AS VARCHAR(100)  
DECLARE  @LevelID2Sub AS VARCHAR(100)  
  
DECLARE  @strSQL10  AS varchar(8000),  
   @strSQL20  AS Nvarchar(MAX),  
   @strSQL30  AS Nvarchar(MAX),  
   @strSQL40  AS varchar(8000),  
   @strSQL50  AS varchar(8000),  
   @strSQL60  AS varchar(8000),  
   @strSQL70  AS varchar(8000),  
   @strSQL80  AS Nvarchar(MAX),  
   @strSQL90  AS varchar(8000),  
   @strSQL100  AS varchar(8000),  
   @strSQLSum  AS varchar(8000),  
   @strSQLSumGroup AS varchar(8000),  
   @TypeDate  AS varchar(500),  
   @LevelID1  AS varchar(150),  
   @LevelID2  AS varchar(150),  
   @LevelID3  AS varchar(50),  
   @BaseCurrency AS varchar(20),  
   @cFromDate  AS varchar(10),  
   @cToDate  AS varchar(10),  
   @cFromMonthYear AS varchar(10),  
   @cToMonthYear AS varchar(10),  
   @OpeningCondit AS varchar(500),  
   @NewCondit  AS varchar(500),  
   @ClosingCondit AS varchar(500),  
   @YTDCondit  AS varchar(500),  
   @GroupID1  AS varchar(50),  
   @GroupID2  AS varchar(50),  
   @GroupID1U  AS varchar(50),  
   @GroupID2U  AS varchar(50),  
   @strGROUPCT  AS VARCHAR(8000),  
   @strWHERE  AS VARCHAR(8000)   
  
SELECT @strWHERE = '', @strSQLSum = '', @strSQLSumGroup = '', @strGROUPCT = '',  
  @strSQL10 = '', @strSQL20 = '', @strSQL30 = '', @strSQL40 = '', @strSQL50 = '', @strSQL60 = '', @strSQL70 = '', @strSQL80 = '', @strSQL90 = '', @strSQL100 = ''  
  
CREATE TABLE #D04P0020_CT  
(  
 GroupID1 VARCHAR(100) NULL DEFAULT(''),  
 GroupID2 VARCHAR(100) NULL DEFAULT(''),  
 ObjectID VARCHAR(50) NULL DEFAULT(''),  
 ObjectTypeID VARCHAR(50) NULL DEFAULT(''),  
 AccountID VARCHAR(50) NULL DEFAULT(''),  
 CurrencyID VARCHAR(50) NULL DEFAULT(''),  
 ExchangeRate DECIMAL(28,8) NULL DEFAULT(0),  
 TranMonth TINYINT NULL DEFAULT(0),  
 TranYear INT NULL DEFAULT(0),  
 RPTransactionType VARCHAR(50) NULL DEFAULT(''),  
 TransactionTypeID VARCHAR(50) NULL DEFAULT(''),  
 DebitAccountID VARCHAR(50) NULL DEFAULT(''),  
 CreditAccountID VARCHAR(50) NULL DEFAULT(''),  
 CorAccountID VARCHAR(50) NULL DEFAULT(''),  
 ItemName NVARCHAR(2000) NULL DEFAULT(''),  
 ItemNameU NVARCHAR(1000) NULL DEFAULT(''),  
 VoucherNo VARCHAR(50) NULL DEFAULT(''),  
 VoucherTypeID VARCHAR(50) NULL DEFAULT(''),  
 VoucherDate DATETIME NULL,     
 RefNo VARCHAR(100) NULL DEFAULT(''),  
 RefDate DATETIME NULL,  
 Serial VARCHAR(100) NULL DEFAULT(''),  
 DueDate DATETIME NULL,  
 Discount DECIMAL(28,8) NULL DEFAULT(0),  
 DiscountDate DATETIME NULL,  
 IsDiscount TINYINT  NULL DEFAULT(0),  
 DiscountID VARCHAR(50) NULL DEFAULT(''),  
 Notes NVARCHAR(500) NULL DEFAULT(''),  
 LCNo VARCHAR(50) NULL DEFAULT(''),  
 LCDesc NVARCHAR(500) NULL DEFAULT(''),   
 Description NVARCHAR(2000) NULL DEFAULT(''),  
 DescriptionU NVARCHAR(1000) NULL DEFAULT(''),  
 ProjectID Varchar(50),  
 ProjectName NVarchar(250),  
 TaskID Varchar(50),  
 TaskName NVarchar(250),  
 POID varchar(50),  
 OriginalOpening DECIMAL(28,8) NULL DEFAULT(0),  
 ConvertedOpening DECIMAL(28,8) NULL DEFAULT(0),  
 OriginalDebit DECIMAL(28,8) NULL DEFAULT(0),  
 ConvertedDebit DECIMAL(28,8) NULL DEFAULT(0),  
 OriginalCredit DECIMAL(28,8) NULL DEFAULT(0),  
 ConvertedCredit DECIMAL(28,8) NULL DEFAULT(0),  
 OriginalClosing DECIMAL(28,8) NULL DEFAULT(0),  
 ConvertedClosing DECIMAL(28,8) NULL DEFAULT(0),  
 OriginalDebitYTD DECIMAL(28,8) NULL DEFAULT(0),  
 ConvertedDebitYTD DECIMAL(28,8) NULL DEFAULT(0),  
 OriginalCreditYTD DECIMAL(28,8) NULL DEFAULT(0),  
 ConvertedCreditYTD DECIMAL(28,8) NULL DEFAULT(0),  
 DebtManagerTypeID Varchar(20),  
    DebtManagerID Varchar(50),  
 OrderNum INT IDENTITY (1,1),  
 Ana01ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana02ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana03ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana04ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana05ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana06ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana07ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana08ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana09ID  VARCHAR(50) NULL DEFAULT(''),  
 Ana10ID  VARCHAR(50) NULL DEFAULT(''),  
 DivisionID VARCHAR(50) NULL DEFAULT('')  
)  
  
SET @cFromDate=CONVERT(varchar(10),@FromDate,101)  
SET @cToDate=CONVERT(varchar(10),@ToDate,101)  
SET @cFromMonthYear=STR(@FromMonth+100*@FromYear)  
SET @cToMonthYear=STR(@ToMonth+100*@ToYear)  
  
SET @BaseCurrency = (SELECT TOP 1 BaseCurrencyID FROM D91T0025 WITH (NOLOCK))  
  
SET @LevelID1=( CASE @Level1 WHEN 1 THEN ' LTRIM(RTRIM(B.ObjectTypeID)) + ''-'' + LTRIM(RTRIM(B.ObjectID))'   
        WHEN 2 THEN 'B.AccountID'   
        ELSE 'B.CurrencyID'   
    END)  
      
SET @LevelID2=( CASE @Level2 WHEN 1 THEN ' LTRIM(RTRIM(B.ObjectTypeID)) + ''-'' + LTRIM(RTRIM(B.ObjectID))'   
        WHEN 2 THEN 'B.AccountID'   
        ELSE 'B.CurrencyID'   
    END)  
  
SET @LevelID1Sub=( CASE @Level1 WHEN 1 THEN ' LTRIM(RTRIM(ObjectTypeID)) + ''-'' + LTRIM(RTRIM(ObjectID))'   
         WHEN 2 THEN 'AccountID'   
         ELSE 'CurrencyID'   
     END)  
       
SET @LevelID2Sub=( CASE @Level2 WHEN 1 THEN ' LTRIM(RTRIM(ObjectTypeID)) + ''-'' + LTRIM(RTRIM(ObjectID))'   
         WHEN 2 THEN 'AccountID'   
         ELSE 'CurrencyID'   
     END)  
  
  
SET @GroupID1=(CASE @Level1 WHEN 1 THEN ' ObjectName'+@U+''  
       WHEN 2 THEN 'AccountName'+@U+''   
       ELSE 'CurrencyName'+@U+''  
     END)  
SET @GroupID2=(CASE @Level2 WHEN 1 THEN ' ObjectName'+@U+''   
       WHEN 2 THEN 'AccountName'+@U+''   
       ELSE 'CurrencyName'+@U+''   
    END)  
  
SET @GroupID1U=(CASE @Level1 WHEN 1 THEN ' ObjectNameU'   
        WHEN 2 THEN 'AccountNameU'   
        ELSE 'CurrencyNameU'   
    END)  
          
SET @GroupID2U=(CASE @Level2 WHEN 1 THEN ' ObjectNameU'   
        WHEN 2 THEN 'AccountNameU'   
        ELSE 'CurrencyNameU'   
    END)  
  
IF @TypeD = 1  
 SET @TypeDate = 'RefDate'  
ELSE IF @TypeD = 2   
 SET @TypeDate = 'VoucherDate'  
ELSE IF @TypeD=3   
 SET @TypeDate=' CASE WHEN DueDate IS NOT NULL AND DueDate <> ''01/01/1900'' THEN DueDate  
     ELSE  CASE WHEN RefDate IS NOT NULL AND RefDate <> ''01/01/1900'' THEN RefDate   
       ELSE VoucherDate END  
     END'  
  
SET @OpeningCondit=(CASE WHEN @TypeD<>0 THEN @TypeDate+' < '''+@cFromDate+''''  
       ELSE 'TranMonth + 100*TranYear < '+@cFromMonthYear END)  
SET @NewCondit=(CASE WHEN @TypeD<>0 THEN @TypeDate+' BETWEEN '''+@cFromDate+''' AND '''+@cToDate+''''  
      ELSE  'TranMonth + 100*TranYear BETWEEN '+@cFromMonthYear+' AND '+@cToMonthYear END)  
SET @ClosingCondit=(CASE WHEN @TypeD<>0 THEN @TypeDate+' <= '''+@cToDate+''''  
       ELSE 'TranMonth + 100*TranYear <='+@cToMonthYear END)  
SET @YTDCondit='TranMonth+100*TranYear >'+STR(@FromYear*100)+' AND '+@ClosingCondit  
  
------------->> Dieu kien loc  
---- Neu co check chi tiet tai khoan con thi gan lai @FromAccountID, @ToAccountID  
IF @IsDetailAccount = 1 AND @FromAccountID <> '%' AND @ToAccountID <> '%'  
BEGIN  
 SELECT @FromAccountID = MIN(AccountID)  
 FROM D90T0001 WITH(NOLOCK)  
 WHERE AccountID LIKE @FromAccountID+'%'  
  
 SELECT @ToAccountID = MAX(AccountID)  
 FROM D90T0001 WITH(NOLOCK)  
 WHERE AccountID LIKE @ToAccountID+'%'  
  
 --SELECT @FromAccountID, @ToAccountID  
END  
  
IF (@DivisionID <> '%')  
 SET @strWHERE = @strWHERE + ' AND DivisionID = '''+ @DivisionID + ''' '  
   
IF (@CurrencyID <> '%')  
 SET @strWHERE = @strWHERE + ' AND A.CurrencyID  = '''+ @CurrencyID + ''' '  
   
IF (@FromAccountID <> '%')  
 SET @strWHERE = @strWHERE + ' AND A.AccountID >= '''+ @FromAccountID + '''  
          AND A.AccountID <= '''+ @ToAccountID + ''' '  
            
IF (@ObjectTypeID <> '%' AND @ObjectTypeID <> '')  
 SET @strWHERE = @strWHERE + ' AND A.ObjectTypeID  = '''+ @ObjectTypeID + ''' '  
   
IF (@strFindObjectID <> '')  
 SET @strWHERE = @strWHERE + ' AND A.ObjectID IN ' + @strFindObjectID  
ELSE  
BEGIN  
 IF (@FromObjectID <> '%' AND @ToObjectID <> '%')      
  SET @strWHERE = @strWHERE + ' AND A.ObjectID >= '''+ @FromObjectID + '''  
           AND A.ObjectID <= '''+ @ToObjectID + ''' '  
END  
  
IF (@DebtManagerTypeID <> '%' AND @DebtManagerTypeID <> '')  
 SET @strWHERE = @strWHERE + ' AND A.DebtManagerTypeID  LIKE '''+ @DebtManagerTypeID + ''' '  
  
IF (@DebtManagerIDFrom <> '%' AND @DebtManagerIDFrom <>'') OR (@DebtManagerIDTo <> '%' AND @DebtManagerIDTo <>'')  
   SET @strWhere=@strWhere + ' AND A.DebtManagerID  >= ''' + @DebtManagerIDFrom + ''' AND A.DebtManagerID  <= '''+@DebtManagerIDTo+''''  
-------------<<  
------------->> Group by    
SET @strGROUPCT =   
'   
GROUP BY '   
   +(CASE @Level1 WHEN 1 THEN 'ObjectID, ObjectTypeID  '   
    WHEN 2 THEN 'AccountID '  
      WHEN 3 THEN 'CurrencyID '  END)  
     +(CASE @Level2  WHEN 1 THEN ', ObjectID, ObjectTypeID  '  
      WHEN 2 THEN ', AccountID '  
      WHEN 3 THEN ', CurrencyID '  END)  
     +(CASE WHEN @IsBaseCurrency <> 1 THEN ', CurrencyID,ExchangeRate ' ELSE ' ' END)+  
  ', TranMonth,   TranYear,  
   RPTransactionType, TransactionTypeID,'  
   +(CASE WHEN @ShowCorAccountID=1 THEN 'DebitAccountID, CreditAccountID,CorAccountID,ItemName'+@U+',ItemNameU,OrdinaryNo,  
     
   '   
    ELSE '' END)+'  
   VoucherID,    VoucherTypeID,   VoucherDate,  BatchID,  
   RefNo,     RefDate,    Serial,    DueDate,  
   Discount,    DiscountDate,   IsDiscount,   DiscountID,   
   Notes'+@U+',   LCNo,     LCDesc'+@U+',   Description'+@U+' ,DescriptionU , POID  
   -- ,  
   -- ProjectID,    ProjectName'+@U+',  TaskID,    TaskName'+@U+'    
   --,Ana01ID, Ana02ID, Ana03ID, Ana04ID, Ana05ID, Ana06ID, Ana07ID, Ana08ID, Ana09ID, Ana10ID   
'  
  
-------------<< Lay du lieu chi tiet nhoi vao bang #D04P0020_CT: Bao gom ca du lieu Archive neu co  
EXEC D04P0025  @DivisionID,@IsBaseCurrency,@ShowCorAccountID,@UserID,@CodeTable,@BaseCurrency,@Level1,@Level2, @LevelID1,@LevelID2,  
    @NewCondit,@OpeningCondit,@ClosingCondit,@YTDCondit,@strWHERE,@strGROUPCT,@LevelID1Sub,@LevelID2Sub,@IncludeArchivedData  
--SELECT ObjectID, RN FROM #D04P0020_CT ORDER BY ObjectID, RN  
DELETE FROM D04V0020 WHERE USERID = @UserID  
  
SET @strSQL10 =  
'  
INSERT INTO D04V0020  
   (  
    DirectorName,  ChiefAccountantName,  
    UserID,   
    GroupID1,    GroupName1,   
    GroupID2,    GroupName2,  
    GroupName1U,  GroupName2U,     
    AccountID,    AccountName,  
    ObjectID,    ObjectTypeID,  
    TelNo, FaxNo, MobileNo, Email, BranchName, BankCode, Website, BankAccountNo,  
    CurrencyID,   ExchangeRate,  
    ObjectAddress,   CreditLimit,   ObjectName,  
    TranMonth,    TranYear,   
    RPTransactionType,  TransactionTypeID,  
    DebitAccountID,  CreditAccountID,  
    CorAccountID,  
    VoucherNo,    VoucherTypeID,   VoucherDate,   
    RefNo,     RefDate,    Serial,     DueDate,  
    Discount,    DiscountDate,   IsDiscount,    DiscountID,   
    Notes,    LCNo,    LCDesc,     Description,   
    DescriptionU,  ItemName,   ItemNameU,  
    OriginalOpening,  ConvertedOpening,  
    OriginalDebit,   OriginalCredit,   
    ConvertedDebit,  ConvertedCredit,  
    OriginalClosing, ConvertedClosing,     
    DebitOriginalAmount,     CreditOriginalAmount,  
    DebitConvertedAmount,      CreditConvertedAmount,    
    OriginalDebitYTD,       OriginalCreditYTD,   
    ConvertedDebitYTD,       ConvertedCreditYTD,     
    CreditOriginalOpening,      DebitOriginalOpening,   
    CreditConvertedOpening,     DebitConvertedOpening,  
    CreditOriginalClosing,      DebitOriginalClosing,  
    CreditConvertedClosing,     DebitConvertedClosing'  
    + CASE WHEN @Level1=2  THEN ',GroupName101'  ELSE '' END  
    + CASE WHEN @Level2=2  THEN ',GroupName201'  ELSE '' END   
    + CASE WHEN @Level1=2  THEN ',GroupName101U'  ELSE '' END  
    + CASE WHEN @Level2=2  THEN ',GroupName201U'  ELSE '' END  
    + ', DivisionID, DivisionName, ProjectID, ProjectName, TaskID, TaskName,  POID,  
    CompanyName, CompanyStreet, CompanyPhone, CompanyFax, Group1, Group2, Booking, DeclarationNo, DebtManagerTypeID, DebtManagerID, OrderNum,  
    Ana01ID, Ana02ID, Ana03ID, Ana04ID, Ana05ID,Ana06ID, Ana07ID, Ana08ID, Ana09ID, Ana10ID  
   )  
'        
SET @strSQL20 =    
N'  
SELECT   N'''+@DirectorName+''' AS DirectorName,  
    N'''+@ChiefAccountantName+''' AS ChiefAccountantName,  
    '''+@UserID+''' AS UserID,  
    '+@LevelID1+' AS GroupID1,  ISNULL('+@GroupID1+','' '') AS GroupName1,  
    '+@LevelID2+' AS GroupID2,  ISNULL('+@GroupID2+','' '') AS GroupName2,  
    ISNULL('+@GroupID1U+','' '') AS GroupName1U,ISNULL('+@GroupID2U+','' '') AS GroupName2U,  
    B.AccountID,  Account.AccountName'+@U+',  
    B.ObjectID,   B.ObjectTypeID,  
    Object.TelNo,  Object.FaxNo, Object.MobileNo, Object.Email,   
    Object.BranchName'+@U+',   Object.BankCode, Object.Website,  Object.BankAccountNo,  
    B.CurrencyID,  B.ExchangeRate,  
    Object.ObjectAddress'+@U+',  
    Object.CreditLimit,  
    Object.ObjectName'+@U+',  
    B.TranMonth,   B.TranYear,  
    B.RPTransactionType, B.TransactionTypeID,  
    B.DebitAccountID,   B.CreditAccountID ,   B.CorAccountID,  
    B.VoucherNo,   B.VoucherTypeID,   B.VoucherDate,  
    B.RefNo,    B.RefDate,     B.Serial,   B.DueDate,  
    B.Discount,    B.DiscountDate,    B.IsDiscount,  B.DiscountID,  
    B.Notes,   B.LCNo,      ISNULL(B.LCDesc, ''''),  
    '+CASE WHEN @ShowCorAccountID=1 THEN 'B.ItemName AS Description' ELSE 'B.Description' END+',  
    '+CASE WHEN @ShowCorAccountID=1 THEN 'B.ItemNameU AS DescriptionU' ELSE 'B.DescriptionU' END+',  
    '  
SET @strSQL30=   
N'  
    B.ItemName As ItemName, B.ItemNameU,  
    OriginalOpening,  ConvertedOpening,   
    OriginalDebit,   OriginalCredit,      
    ConvertedDebit,   ConvertedCredit,  
    OriginalClosing,  ConvertedClosing,  
    OriginalDebit AS DebitOriginalAmount,  
    OriginalCredit AS CreditOriginalAmount,  
    ConvertedDebit AS DebitConvertedAmount,  
    ConvertedCredit AS CreditConvertedAmount,  
    OriginalDebitYTD,  OriginalCreditYTD,  
    ConvertedDebitYTD,  ConvertedCreditYTD,  
    dbo.D04N0010(OriginalOpening,0,0) AS CreditOriginalOpening,  
    ABS(dbo.D04N0010(OriginalOpening, 0,1)) AS DebitOriginalOpening,  
    dbo.D04N0010(ConvertedOpening,0,0) AS CreditConvertedOpening,  
    ABS(dbo.D04N0010(ConvertedOpening,0,1)) AS DebitConvertedOpening,  
    dbo.D04N0010(OriginalClosing,0,0) AS CreditOriginalClosing,  
    ABS(dbo.D04N0010(OriginalClosing,0,1)) AS DebitOriginalClosing,  
    dbo.D04N0010(ConvertedClosing,0,0) AS CreditConvertedClosing,  
    ABS(dbo.D04N0010(ConvertedClosing,0,1)) AS DebitConvertedClosing' +  
    CASE WHEN @Level1=2  THEN ',ISNULL(AccountName01'+@U+','''') AS GroupName101'  ELSE '' END +  
    CASE WHEN @Level2=2  THEN ',ISNULL(AccountName01'+@U+','''') AS GroupName201'  ELSE '' END +  
    CASE WHEN @Level1=2  THEN ',ISNULL(AccountName01U,'''') AS GroupName101U'  ELSE '' END +  
    CASE WHEN @Level2=2  THEN ',ISNULL(AccountName01U,'''') AS GroupName201U'  ELSE '' END +',  
    B.DivisionID,  
    ISNULL(CompanyName'+@U+', '''') AS DivisionName,   
    ISNULL(ProjectID,''''), ISNULL(ProjectName,''''), ISNULL(TaskID,''''), ISNULL(TaskName,''''), B.POID,  
     CONVERT(nvarchar(500), N'''+Isnull(@CompanyName,'')+''') AS CompanyName,  
    CONVERT(nvarchar(500), N'''+Isnull(@CompanyStreet,'')+''') AS CompanyStreet,   
    CONVERT(varchar(50), '''+Isnull(@CompanyPhone,'')+''') AS CompanyPhone,  
    CONVERT(varchar(50), '''+Isnull(@CompanyFax,'')+''') AS CompanyFax,   
    ISNULL('+@LevelID1+' + '' - '' + ISNULL('+@GroupID1+','' ''),'''') AS Group1,  
    ISNULL('+@LevelID2+' + '' - '' + ISNULL('+@GroupID2+','' ''),'''') AS Group2,  
    ISNULL(B.DebitAccountID + '' / '' + B.CreditAccountID,'''') AS Booking,  
    CONVERT(varchar(50), '''') AS DeclarationNo,  
    B.DebtManagerTypeID AS DebtManagerTypeID, B.DebtManagerID AS DebtManagerID, B.OrderNum,  
    Ana01ID, Ana02ID, Ana03ID, Ana04ID, Ana05ID,Ana06ID, Ana07ID, Ana08ID, Ana09ID, Ana10ID  
'  
SET @strSQL40 =   
'  
FROM   #D04P0020_CT AS B  
LEFT OUTER JOIN Object WITH (NOLOCK)   
   ON Object.ObjectTypeID = B.ObjectTypeID AND Object.ObjectID = B.ObjectID  
LEFT OUTER JOIN Account    
   ON Account.AccountID = B.AccountID  
LEFT OUTER JOIN D91T0010 WITH (NOLOCK)   
   ON B.CurrencyID = D91T0010.CurrencyID  
LEFT JOIN  D91V0016  
   ON  D91V0016.DivisionID = B.DivisionID   
'+ CASE WHEN @IsYTD = 0 THEN   
'   
WHERE   (OriginalOpening <> 0 OR ConvertedOpening <> 0 OR OriginalDebit <> 0 OR ConvertedDebit <> 0   
    OR OriginalCredit <> 0 OR ConvertedCredit <> 0) '   
 ELSE   
'  
WHERE   (OriginalOpening <> 0 OR ConvertedOpening <> 0 OR OriginalDebit <> 0 OR ConvertedDebit <> 0   
    OR OriginalCredit <> 0 OR  ConvertedCredit <> 0 OR OriginalDebitYTD <> 0 OR  ConvertedDebitYTD <> 0   
    OR OriginalCreditYTD <> 0 OR ConvertedCreditYTD <> 0)' END +'   
ORDER BY  GroupID1, GroupID2, D91T0010.CurrencyID'+(CASE WHEN @strOrder<>'' THEN ','+@strOrder ELSE '' END)  
        
--PRINT (@strSQL10)  
--PRINT (@strSQL20)  
--PRINT (@strSQL30)  
--PRINT (@strSQL40)  
EXEC(@strSQL10 + @strSQL20 + @strSQL30 + @strSQL40)   
        
SET @strSQLSumGroup =  
'  
SELECT   GroupID1, GroupID2,  
   SUM (CreditOriginalOpening) AS CreditOriginalOpening,  
   SUM(DebitOriginalOpening) AS DebitOriginalOpening,  
   SUM(CreditConvertedOpening) AS CreditConvertedOpening,  
   SUM(DebitConvertedOpening) AS DebitConvertedOpening,  
   SUM(OriginalCredit) AS OriginalCredit,  
   SUM(OriginalDebit) AS OriginalDebit,  
   SUM(ConvertedCredit) AS ConvertedCredit,  
   SUM(ConvertedDebit) AS ConvertedDebit,  
   SUM(CreditOriginalClosing) AS CreditOriginalClosing,  
   SUM(DebitOriginalClosing) AS DebitOriginalClosing,  
   SUM(CreditConvertedClosing) AS CreditConvertedClosing,  
   SUM(DebitConvertedClosing) AS DebitConvertedClosing,  
   SUM(OriginalCreditYTD) AS OriginalCreditYTD,  
   SUM(OriginalDebitYTD) AS OriginalDebitYTD,  
   SUM(ConvertedCreditYTD) AS ConvertedCreditYTD,  
   SUM(ConvertedDebitYTD) AS ConvertedDebitYTD  
FROM   D04V0020   
WHERE  USERID='''+@UserID+'''   
GROUP BY GroupID1,GroupID2  
'  
                                                 
SET @strSQL50 =  
'  
UPDATE D04V0020   
SET  G2OriginalCreditOpening='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.CreditOriginalOpening-B.DebitOriginalOpening,0,0)' ELSE 'B.CreditOriginalOpening' END+',  
  G2OriginalDebitOpening='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.DebitOriginalOpening-B.CreditOriginalOpening,0,0)' ELSE 'B.DebitOriginalOpening' END+',  
  G2ConvertedCreditOpening='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.CreditConvertedOpening-B.DebitConvertedOpening,0,0)' ELSE 'B.CreditConvertedOpening' END+',  
  G2ConvertedDebitOpening='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.DebitConvertedOpening-B.CreditConvertedOpening,0,0)' ELSE 'B.DebitConvertedOpening' END+',  
  G2OriginalCredit=B.OriginalCredit,  
  G2OriginalDebit=B.OriginalDebit,  
  G2ConvertedCredit=B.ConvertedCredit,  
  G2ConvertedDebit=B.ConvertedDebit,  
  G2OriginalCreditClosing='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.CreditOriginalClosing-B.DebitOriginalClosing,0,0)' ELSE 'B.CreditOriginalClosing' END+',  
  G2OriginalDebitClosing='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.DebitOriginalClosing-B.CreditOriginalClosing,0,0)' ELSE 'B.DebitOriginalClosing' END+',  
  G2ConvertedCreditClosing='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.CreditConvertedClosing-B.DebitConvertedClosing,0,0)' ELSE 'B.CreditConvertedClosing' END+',  
  G2ConvertedDebitClosing='+CASE WHEN @BalanceLevel2=0 THEN 'dbo.D04N0010(B.DebitConvertedClosing-B.CreditConvertedClosing,0,0)' ELSE 'B.DebitConvertedClosing' END+',  
  G2OriginalCreditYTD=B.OriginalCreditYTD,  
  G2OriginalDebitYTD=B.OriginalDebitYTD,  
  G2ConvertedCreditYTD=B.ConvertedCreditYTD,  
  G2ConvertedDebitYTD=B.ConvertedDebitYTD,  
  [SUM]='+CASE WHEN @IsSumLevel2=1 THEN   
    (CASE WHEN @BalanceLevel2 = 0 THEN '1' ELSE '2' END)  
   ELSE 'NULL' END+'     
FROM (SELECT  GroupID1, GroupID2,  
     SUM(dbo.D04N0010(CreditOriginalOpening-DebitOriginalOpening,0,0)) AS CreditOriginalOpening,  
     SUM(dbo.D04N0010(DebitOriginalOpening-CreditOriginalOpening,0,0)) AS DebitOriginalOpening,  
     SUM(dbo.D04N0010(CreditConvertedOpening-DebitConvertedOpening,0,0)) AS CreditConvertedOpening,  
     SUM(dbo.D04N0010(DebitConvertedOpening-CreditConvertedOpening,0,0)) AS DebitConvertedOpening,  
     SUM(OriginalCredit) AS OriginalCredit  
     ,SUM(OriginalDebit) AS OriginalDebit,  
     SUM(ConvertedCredit) AS ConvertedCredit,  
     SUM(ConvertedDebit) AS ConvertedDebit,  
     SUM(dbo.D04N0010(CreditOriginalClosing-DebitOriginalClosing,0,0)) AS CreditOriginalClosing,  
     SUM(dbo.D04N0010(DebitOriginalClosing-CreditOriginalClosing,0,0)) AS DebitOriginalClosing,  
     SUM(dbo.D04N0010(CreditConvertedClosing-DebitConvertedClosing,0,0)) AS CreditConvertedClosing,  
     SUM(dbo.D04N0010(DebitConvertedClosing-CreditConvertedClosing,0,0)) AS DebitConvertedClosing,  
     SUM(OriginalCreditYTD) AS OriginalCreditYTD,SUM(OriginalDebitYTD) AS OriginalDebitYTD,  
     SUM(ConvertedCreditYTD) AS ConvertedCreditYTD,SUM(ConvertedDebitYTD) AS ConvertedDebitYTD  
  FROM  ('+@strSQLSumGroup+') AS Sum   
  GROUP BY GroupID1, GroupID2  
  ) AS B   
WHERE D04V0020.GroupID1 = B.GroupID1   
  AND D04V0020.GroupID2 = B.GroupID2   
  AND USERID='''+@UserID+''''  
  
    
SET @strSQL60 =  
'  
UPDATE D04V0020   
SET  G1OriginalCreditOpening=dbo.D04N0010(B.CreditOriginalOpening-B.DebitOriginalOpening,0,0),  
  G1OriginalDebitOpening=dbo.D04N0010(B.DebitOriginalOpening-B.CreditOriginalOpening,0,0),  
  G1ConvertedCreditOpening=dbo.D04N0010(B.CreditConvertedOpening-B.DebitConvertedOpening,0,0),  
  G1ConvertedDebitOpening=dbo.D04N0010(B.DebitConvertedOpening-B.CreditConvertedOpening,0,0),  
  G1OriginalCredit=B.OriginalCredit,  
  G1OriginalDebit=B.OriginalDebit,  
  G1ConvertedCredit=B.ConvertedCredit,  
  G1ConvertedDebit=B.ConvertedDebit,  
  G1OriginalCreditClosing=dbo.D04N0010(B.CreditOriginalClosing-B.DebitOriginalClosing,0,0),  
  G1OriginalDebitClosing=dbo.D04N0010(B.DebitOriginalClosing-B.CreditOriginalClosing,0,0),  
  G1ConvertedCreditClosing=dbo.D04N0010(B.CreditConvertedClosing-B.DebitConvertedClosing,0,0),  
  G1ConvertedDebitClosing=dbo.D04N0010(B.DebitConvertedClosing-B.CreditConvertedClosing,0,0),  
  G1OriginalCreditYTD=B.OriginalCreditYTD,  
  G1OriginalDebitYTD=B.OriginalDebitYTD,  
  G1ConvertedCreditYTD=B.ConvertedCreditYTD,  
  G1ConvertedDebitYTD=B.ConvertedDebitYTD,  
  
  ConvertedDebit=B.ConvertedDebit,  
  ConvertedCredit=B.ConvertedCredit,  
  OriginalDebit=B.OriginalDebit,  
  OriginalCredit=B.OriginalCredit,  
  
  CreditOriginalOpening=dbo.D04N0010(B.CreditOriginalOpening-B.DebitOriginalOpening,0,0),  
  DebitOriginalOpening=dbo.D04N0010(B.DebitOriginalOpening-B.CreditOriginalOpening,0,0),  
  CreditConvertedOpening=dbo.D04N0010(B.CreditConvertedOpening-B.DebitConvertedOpening,0,0),  
  
  DebitConvertedOpening=dbo.D04N0010(B.DebitConvertedOpening-B.CreditConvertedOpening,0,0),  
  
  CreditOriginalClosing=dbo.D04N0010(B.CreditOriginalClosing-B.DebitOriginalClosing,0,0),  
  DebitOriginalClosing=dbo.D04N0010(B.DebitOriginalClosing-B.CreditOriginalClosing,0,0),  
  CreditConvertedClosing=dbo.D04N0010(B.CreditConvertedClosing-B.DebitConvertedClosing,0,0),  
  DebitConvertedClosing=dbo.D04N0010(B.DebitConvertedClosing-B.CreditConvertedClosing,0,0),  
  
  SUM1='+CASE WHEN @IsSumLevel1=1 THEN '1' ELSE 'NULL' END+'  
FROM ('+@strSQLSumGroup+') AS B   
WHERE D04V0020.GroupID1 = B.GroupID1   
  AND D04V0020.GroupID2 = B.GroupID2   
  AND USERID = '''+@UserID+''''  
   
  
 ---begin Update truong so to khai DeclarationDate (ID86355) THITHu  
  
 DECLARE @strTemp VARCHAR(8000)  
SET @strTemp =   
'  
 CREATE TABLE #D04T0003_Temp (DivisionID VARCHAR(50) DEFAULT(''''), VoucherID VARCHAR(50) DEFAULT(''''), DeclarationNo VARCHAR(50) DEFAULT(''''))  
  
 INSERT INTO #D04T0003_Temp  
 SELECT T04.DivisionID, T04.VoucherID, T04.DeclarationNo  
 FROM D04T0003 T04 WITH(NOLOCK)  
 WHERE DivisionID = ''' + @DivisionID + '''  
 AND  ISNULL(DeclarationDate, '''') <> ''''  
 AND  ' + CASE WHEN @TypeD= 0 THEN ' TranMonth + TranYear * 100 >= ' + CONVERT(VARCHAR(20), @FromMonth + @FromYear * 100) + ' AND TranMonth + TranYear * 100 <= ' + CONVERT(VARCHAR(20), @ToMonth + @ToYear * 100) + '' ELSE '1=1' END  
  
SET @strTemp = @strTemp+  
'  
 UPDATE  D4  
 SET   D4.DeclarationNo = D1.DeclarationNo  
 FROM  D04V0020 D4  
 LEFT JOIN  #D04T0003_TEMP D1 WITH(NOLOCK)   
  ON D1.DivisionID = D4.DivisionID  
   AND D1.VoucherID = D4.VoucherNo   
   AND D1.DeclarationNo <> ''''  
  
'  
 --- End Update truong so to khai DeclarationDate (ID86355) THITHu  
  
 -------------------------------Dinh nghia du lieu-----------------------  
  
  
IF EXISTS (SELECT TOP 1 1 FROM D89T1010 WITH (NOLOCK)  
       WHERE  FormID='D04F0020' AND Level='Advance'  
     AND DataID in ('POVoucherNo','POVoucherDesc','POVoucherNum') AND ParameterType = 'PO')  
  
  
BEGIN   
 SET @strSQL70 =   
 '  
 DECLARE @FieldName varchar(250),@DataID varchar(250),@DataType tinyint,@STRSQL_Field Varchar(8000) , @cur_field cursor  
   SET @cur_field = CURSOR FAST_FORWARD FOR  
        SELECT FieldName,DataID,DataType  
        FROM D89T1010 WITH(NOLOCK)  
        WHERE Type = ''PO''   
          AND FormID = ''D04F0020''              
   OPEN @cur_field    
   FETCH NEXT FROM @cur_field INTO @FieldName,@DataID,@DataType  
   WHILE @@FETCH_STATUS = 0                        
   BEGIN  
     SET @STRSQL_Field = ''  
     UPDATE D04V0020  
     SET ''+@FieldName+''=CASE ''''''+@DataID+'''''' WHEN ''''POVoucherNo'''' THEN ISNULL(T2.VoucherNo, '''''''')   
                 WHEN ''''POVoucherDesc'''' THEN ISNULL(T2.VoucherDescU, '''''''')  
                 WHEN ''''POVoucherNum'''' THEN ISNULL(T2.DocNo, '''''''')  
                   ELSE CASE WHEN ''+str(@DataType)+'' = 0 THEN ''''0'''' ELSE '''''''' END   
           END     
     FROM  D04V0020 T1  
     INNER JOIN D06T2510 T2 WITH(NOLOCK)   
       ON T2.POID  = T1.POID   
       WHERE T1.POID <> ''''''''     
     ''  
    --PRINT (@STRSQL_Field)  
    EXEC(@STRSQL_Field)  
   FETCH NEXT FROM @cur_field INTO @FieldName,@DataID,@DataType  
   END  
  
   CLOSE @cur_field  
   DEALLOCATE @cur_field   
      
  --SELECT * FROM D04V0020   
  
  --DELETE FROM #Result   
 '  
END  
  
--Dinh nghia du lieu bao cao OCode  
IF EXISTS (SELECT TOP 1 1 FROM D89T1010 WITH (NOLOCK) WHERE ModuleID = '04' AND FormID = 'D04F0020' AND ReportID = @ReportID AND [Level] = 'Advance')  
BEGIN    
DECLARE @strSQL08 AS varchar(8000)  
SELECT @strSQL08='   
 ---- Dinh nghia du lieu cho du lieu nhom  
 SELECT D.*  
 INTO #DefTable  
 FROM (  
   SELECT  CONVERT(varchar(50), CASE WHEN  GroupID = ''OB'' THEN GroupID ELSE '''' END) AS ParameterType,     
      CONVERT(varchar(50), CASE WHEN  GroupID = ''OB'' THEN GroupID ELSE '''' END) AS TYPE,  
      CONVERT(varchar(500), CASE WHEN GroupID = ''OB'' THEN ''LEFT(RS.'' + GroupNo + '',2) + ''''_'''' + RIGHT(RS.'' + GroupNo + '',LEN(RS.'' + GroupNo + '')-3)'' ELSE '''' END) AS KeyExpression  
   FROM (  
     SELECT ''LevelID2'' AS GroupNo, ''' + @Level2 + ''' AS GroupID  
     UNION   
     SELECT ''LevelID1'' AS GroupNo, ''' + @Level1 + ''' AS GroupID   
    ) A  
  ) D  
    
 ---- Dinh nghia du lieu cho du lieu chi tiet   
 INSERT INTO #DefTable (ParameterType, TYPE, KeyExpression)  
 SELECT  ParameterType, TYPE, KeyExpression  
 FROM (    
   SELECT ''OB'' AS ParameterType, ''OB'' AS TYPE, ''RS.ObjectTypeID + ''''_'''' + RS.ObjectID'' AS KeyExpression   
  ) D   
 WHERE ParameterType+Type NOT IN (SELECT ParameterType+Type FROM #DefTable)           
              
 DELETE #DefTable   
 WHERE ParameterType + ''_'' + Type NOT IN ( SELECT ParameterType + ''_'' + Type   
             FROM D89T1010 T10 WITH (NOLOCK)  
             WHERE ModuleID = ''04''   
               AND FormID = ''D04F0020''  
               AND ReportID = ''' + @ReportID + ''')   
   OR KeyExpression = ''''  
   
   IF EXISTS (SELECT TOP 1 1 FROM #DefTable)   
   EXEC D89P1020 ''04'', ''D04F0020'', ''' + @ReportID + ''', ''D04V0020'', ''#DefTable'', ''' + @UserID + ''', '+Str(@CodeTable)+'  
     
'  
END   
IF EXISTS (SELECT TOP 1 1 FROM D89T1010 WITH(NOLOCK) WHERE ModuleID = '04' AND FormID = 'D04F0020' AND ReportID = @ReportID  AND [Level] = 'Advance' and ParameterType = 'SIN' AND DataID IN('OriginalTax')   
   )  
BEGIN  
SET @strSQL08 = @strSQL08 + '   
DECLARE @FieldName_SIN VARCHAR(50), @DataID_SIN varchar(50), @DataType_SIN varchar(50), @STRSQL_SIN VARCHAR(4000) = '''', @cur_SIN cursor  
 SET @cur_SIN = CURSOR FAST_FORWARD FOR  
     SELECT FieldName, DataID, DataType  
     FROM D89T1010 WITH(NOLOCK)  
     WHERE Type = ''SIN''   
       AND FormID = ''D04F0020''  
       AND ReportID ='''+@ReportID+'''   
       AND DataID IN (''OriginalTax'')      
 OPEN @cur_SIN    
 FETCH NEXT FROM @cur_SIN INTO @FieldName_SIN, @DataID_SIN, @DataType_SIN  
 WHILE @@FETCH_STATUS = 0                                                                                                                                                                                                                                     
                     
 BEGIN  
 IF @DataID_SIN=''OriginalTax''  
  BEGIN  
   SET @STRSQL_SIN = ''  
   UPDATE  T1  
   SET   T1.''+@FieldName_SIN+'' = CASE ''''''+@DataID_SIN+'''''' WHEN ''''OriginalTax'''' THEN T3.VATOAmount  
                    ELSE CASE WHEN ''+str(@DataType_SIN)+'' = 0 THEN ''''0'''' ELSE '''''''' END   
             END  
   FROM D04V0020 T1 WITH (NOLOCK)  
   INNER JOIN D06T2010 T2  WITH (NOLOCK)  
     ON T1.VoucherNo = T2.VoucherNo  
   INNER JOIN D06T2020 T3 WITH (NOLOCK)  
     ON T2.VoucherID = T3.VoucherID  
   ''  
  END  
  
  PRINT (@STRSQL_SIN)  
  EXEC(@STRSQL_SIN)  
  FETCH NEXT FROM @cur_SIN INTO @FieldName_SIN, @DataID_SIN, @DataType_SIN  
 END  
     
 CLOSE @cur_SIN  
 DEALLOCATE @cur_SIN  
'  
END  
SET @strSQL80 =   
N'  
----Cap nhat cac dong chi tiet khong thoa dieu kien loc (cac phieu phat sinh)  
UPDATE D04V0020   
SET  VoucherNo = NULL,  
  VoucherDate = NULL,  
  RefDate = NULL,  
  RefNo = NULL,  
  CurrencyID = NULL,  
  Description = NULL,  
  DescriptionU = NULL,  
  DebitAccountID = NULL,  
  CreditAccountID = NULL  
WHERE USERID = '''+@UserID+'''  
  AND (  
    NOT '+@NewCondit+'   
    OR TransactionTypeID=''SD''  
   )  
   
--Xoa cac dong khong thoa dieu kien  
DELETE FROM D04V0020   
WHERE  UserID = '''+@UserID+'''  
  AND (   
    ( --Cac dong khong co so du dau ky, phat sinh trong ky, luy ke va so du cuoi ky  
     G1ConvertedCreditOpening = 0 AND G1ConvertedDebitOpening = 0   
     AND G1ConvertedDebit = 0 AND G1ConvertedCredit = 0  
     AND G1ConvertedCreditClosing = 0 AND G1ConvertedDebitClosing = 0  
     AND DebitConvertedAmount = 0 AND CreditConvertedAmount = 0  
    )  
    OR   
    ( --Các dong khong thoa dieu kien loc va khong co so du dau ky, so du cuoi ky  
     ISNULL(VoucherNo,'''') = ''''  
     AND G1ConvertedCreditOpening = 0 AND G1ConvertedDebitOpening = 0   
     AND G1ConvertedCreditClosing = 0 AND G1ConvertedDebitClosing = 0  
    )  
   )  
    
UPDATE D04V0020  
SET  VTimeCaption1 = N''' + @VTimeCaption1 + ''',  
  VTimeCaption2 = N''' + @VTimeCaption2 + ''',  
  ETimeCaption1 = N''' + @ETimeCaption1 + ''',  
  ETimeCaption2 = N'''  + @ETimeCaption2 + '''  
WHERE UserID = '''+@UserID+'''  
  
UPDATE  T1  
SET   T1.DebtManagerName = OB.ObjectName'+@U+'  
FROM  D04V0020 T1  
LEFT JOIN OBJECT OB   
ON          OB.ObjectTypeID = T1.DebtManagerTypeID  
AND         OB.ObjectID = T1.DebtManagerID  
WHERE       UserID = '''+@UserID+'''  
  
--ID 137529: Bo sung truong luy ke AccumulatedAmount  
SELECT  GroupID1, GroupID2, AccountID, ObjectTypeID, ObjectID, VoucherNo, VoucherDate,  
   DebitOriginalAmount, CreditOriginalAmount, DebitConvertedAmount, CreditConvertedAmount,  
   G1OriginalCreditOpening, G1OriginalDebitOpening, G1ConvertedDebitOpening, G1ConvertedCreditOpening,  
   AccumulatedAmount,  
   OrderNum, ROW_NUMBER () OVER (PARTITION BY GroupID1, GroupID2 ORDER BY GroupID1, GroupID2, '+CASE WHEN @strOrder = '' THEN 'VoucherDate' ELSE @strOrder END+') AS RN  
INTO  #D04V0020_AccumulatedAmount  
FROM  D04V0020   
WHERE  UserID = '''+@UserID+''' AND DivisionID LIKE '''+@DivisionID+'''  
  
;WITH A (GroupID1, GroupID2, AccountID, ObjectTypeID, ObjectID, VoucherNo, VoucherDate, OrderNum, RN, DebitConvertedAmount, CreditConvertedAmount, AccumulatedAmount)  
AS  
(SELECT  GroupID1, GroupID2, AccountID, ObjectTypeID, ObjectID, VoucherNo, VoucherDate, OrderNum, RN, DebitConvertedAmount, CreditConvertedAmount, CONVERT(DECIMAL(28,4), (G1ConvertedCreditOpening - G1ConvertedDebitOpening) + CreditConvertedAmount - DebitC
onvertedAmount) AS AccumulatedAmount  
FROM  #D04V0020_AccumulatedAmount   
WHERE  RN = 1  
UNION ALL  
SELECT  T.GroupID1, T.GroupID2, T.AccountID, T.ObjectTypeID, T.ObjectID, T.VoucherNo, T.VoucherDate, T.OrderNum, T.RN, T.DebitConvertedAmount, T.CreditConvertedAmount, CONVERT(DECIMAL(28,4), A.AccumulatedAmount + T.CreditConvertedAmount - T.DebitConverted
Amount) AS AccumulatedAmount   
FROM  #D04V0020_AccumulatedAmount T  
INNER JOIN A  
  ON A.GroupID1 = T.GroupID1  
   AND A.GroupID2 = T.GroupID2  
   AND A.AccountID = T.AccountID  
   AND A.ObjectTypeID = T.ObjectTypeID  
   AND A.ObjectID = T.ObjectID  
   AND A.RN + 1 = T.RN  
)  
  
UPDATE  T1  
SET   T1.AccumulatedAmount = A.AccumulatedAmount  
FROM  D04V0020 T1  
INNER JOIN A  
  ON T1.GroupID1 = A.GroupID1  
   AND T1.GroupID2 = A.GroupID2  
   AND T1.AccountID = A.AccountID  
   AND T1.ObjectTypeID = A.ObjectTypeID  
   AND T1.ObjectID = A.ObjectID  
   AND T1.OrderNum = A.OrderNum  
option (maxrecursion 0)      --Khong gioi han vong lap CTE  
  
--END ID 137529: Bo sung truong luy ke AccumulatedAmount  
  
SELECT * INTO #Result FROM D04V0020 WHERE UserID = '''+@UserID+''' AND DivisionID LIKE '''+@DivisionID+'''  
  
  
  
'  
IF EXISTS (SELECT TOP 1 1 FROM TEMPDB.sys.tables WITH(NOLOCK) WHERE OBJECT_ID = OBJECT_ID(N'tempdb.dbo.#D04P1020_DATA'))       
BEGIN  
   
 SET @strSQL90 = '  
   
 INSERT INTO #D04P1020_DATA   
 (  
  OrderNo ,GroupNo ,Level, GroupID1, GroupName1 ,Group1 ,GroupID2 ,GroupName2 ,Group2,  
  VoucherNo ,VoucherDate ,RefNo ,RefDate ,DueDate,Description , DebitAccountID, CreditAccountID, ShowAccountID,  
  OriginalOpening ,ConvertedOpening ,OriginalDebit ,OriginalCredit ,ConvertedDebit ,ConvertedCredit,  
  DebitOriginalAmount, CreditOriginalAmount ,DebitConvertedAmount ,CreditConvertedAmount ,OriginalClosing ,ConvertedClosing ,   
  OriginalDebitYTD ,OriginalCreditYTD ,ConvertedDebitYTD ,ConvertedCreditYTD ,  
  CreditOriginalOpening ,DebitOriginalOpening ,CreditConvertedOpening ,DebitConvertedOpening ,  
  CreditOriginalClosing, DebitOriginalClosing ,CreditConvertedClosing ,DebitConvertedClosing ,  
  G1OriginalDebitOpening ,G1OriginalCreditOpening ,G1ConvertedDebitOpening ,G1ConvertedCreditOpening ,  
  G1OriginalDebit ,G1ConvertedDebit ,G1OriginalCredit ,G1ConvertedCredit,  
  G1OriginalDebitClosing, G1OriginalCreditClosing, G1ConvertedDebitClosing ,G1ConvertedCreditClosing ,  
  G1OriginalDebitYTD ,G1ConvertedDebitYTD,G1OriginalCreditYTD,G1ConvertedCreditYTD,   
  G2OriginalDebitOpening, G2OriginalCreditOpening, G2ConvertedDebitOpening ,G2ConvertedCreditOpening ,  
  G2OriginalDebit ,G2ConvertedDebit ,G2OriginalCredit ,G2ConvertedCredit ,  
  G2OriginalDebitClosing ,G2OriginalCreditClosing ,G2ConvertedDebitClosing ,G2ConvertedCreditClosing ,  
  G2OriginalDebitYTD ,G2ConvertedDebitYTD ,G2OriginalCreditYTD ,G2ConvertedCreditYTD ,  
  VTimeCaption1 ,ETimeCaption1 , DivisionID ,DivisionName ,CurrencyID ,CompanyName,CompanyStreet, CompanyPhone ,CompanyFax,CorAccountID, AccountID  
 )  
 SELECT   
  1 as OrderNo, 1 as GroupNo, 3 AS Level, GroupID1, GroupName1 ,Group1 ,GroupID2 ,GroupName2 ,Group2,  
  VoucherNo ,VoucherDate ,RefNo ,RefDate ,DueDate,Description , DebitAccountID, CreditAccountID, CONCAT(DebitAccountID, ''/'', CreditAccountID) AS ShowAccountID,  
  OriginalOpening ,ConvertedOpening ,OriginalDebit ,OriginalCredit ,ConvertedDebit ,ConvertedCredit,  
  DebitOriginalAmount, CreditOriginalAmount ,DebitConvertedAmount ,CreditConvertedAmount ,OriginalClosing ,ConvertedClosing ,   
  OriginalDebitYTD ,OriginalCreditYTD ,ConvertedDebitYTD ,ConvertedCreditYTD ,  
  CreditOriginalOpening ,DebitOriginalOpening ,CreditConvertedOpening ,DebitConvertedOpening ,  
  CreditOriginalClosing, DebitOriginalClosing ,CreditConvertedClosing ,DebitConvertedClosing ,  
  G1OriginalDebitOpening ,G1OriginalCreditOpening ,G1ConvertedDebitOpening ,G1ConvertedCreditOpening ,  
  G1OriginalDebit ,G1ConvertedDebit ,G1OriginalCredit ,G1ConvertedCredit,  
  G1OriginalDebitClosing, G1OriginalCreditClosing, G1ConvertedDebitClosing ,G1ConvertedCreditClosing ,  
  G1OriginalDebitYTD ,G1ConvertedDebitYTD,G1OriginalCreditYTD,G1ConvertedCreditYTD,   
  G2OriginalDebitOpening, G2OriginalCreditOpening, G2ConvertedDebitOpening ,G2ConvertedCreditOpening ,  
  G2OriginalDebit ,G2ConvertedDebit ,G2OriginalCredit ,G2ConvertedCredit ,  
  G2OriginalDebitClosing ,G2OriginalCreditClosing ,G2ConvertedDebitClosing ,G2ConvertedCreditClosing ,  
  G2OriginalDebitYTD ,G2ConvertedDebitYTD ,G2OriginalCreditYTD ,G2ConvertedCreditYTD ,  
  VTimeCaption1 ,ETimeCaption1 , DivisionID ,DivisionName ,CurrencyID ,CompanyName,CompanyStreet, CompanyPhone ,CompanyFax,CorAccountID, AccountID  
 FROM #Result  
 ORDER BY  GroupID1, GroupID2, VoucherDate  
 DROP TABLE #Result  
  
 '    
END  
ELSE  
BEGIN  
 SET @strSQL80 = @strSQL80 + CASE WHEN @strOrder = '' THEN '  
  
 SELECT * FROM #Result ORDER BY VoucherDate, GroupID1, GroupID2   
 --SELECT * FROM #Result ORDER BY GroupID1, GroupID2, VoucherDate  
 ' ELSE ' SELECT * FROM #Result ORDER BY GroupID1, GroupID2, '+@strOrder END +'   
 DROP TABLE #Result   
    
 '  
END  
  
--PRINT @strSQL50  
--PRINT @strSQL60  
--PRINT @strTemp  
--PRINT @strSQL70  
--PRINT @strSQL08  
--PRINT @strSQL80  
--PRINT @strSQL90  
--PRINT @strSQL100  
EXEC (@strSQL50 + @strSQL60 + @strTemp + @strSQL70 + @strSQL08 + @strSQL80 + @strSQL90+@strSQL100)  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
