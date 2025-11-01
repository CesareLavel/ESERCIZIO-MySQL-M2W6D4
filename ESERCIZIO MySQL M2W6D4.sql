#Esponi lʼanagrafica dei prodotti 
#indicando per ciascun prodotto anche la sua sottocategoria DimProduct, DimProductSubcategory).

use AdventureWorksDW;

select ProductKey,
      EnglishProductName,
      EnglishProductSubcategoryName
FROM dimproduct p
JOIN dimproductsubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey;


#ESERCIZIO 2
# Esponi lʼanagrafica dei prodotti indicando per ciascun prodotto la sua sottocategoria 
# e la sua categoria DimProduct, DimProductSubcategory, DimProductCategory

select ProductKey,
       EnglishProductName,
       EnglishProductSubcategoryName,
       StartDate,
       EndDate,
       p.status
FROM dimproduct p
JOIN dimproductsubcategory s
ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
LEFT JOIN dimproductcategory c 
ON s.ProductCategoryKey = c.ProductCategoryKey;


#ESERCIZIO 3
# Esponi lʼelenco dei soli prodotti venduti DimProduct, FactResellerSales). 

Select DISTINCT p.ProductKey, p.EnglishProductName, c.EnglishProductCategoryName, s.EnglishProductSubcategoryName
FROM dimproduct p
join factresellersales sale
on p.ProductKey = sale.ProductKey
LEFT JOIN dimproductsubcategory s
on p.ProductSubcategoryKey = s.ProductSubcategoryKey
LEFT JOIN dimproductcategory c
on s.ProductCategoryKey = c.ProductCategoryKey;

# ESERCIZIO 4
# Esponi lʼelenco dei prodotti non venduti (considera i soli prodotti finiti 
# cioè quelli per i quali il campo FinishedGoodsFlag è uguale a 1.


select ProductKey, EnglishProductName, FinishedGoodsflag
From dimproduct
Where productKey not in ( select 
                                  ProductKey
                                  From factresellersales )
   AND FinishedGoodsFlag =1 ;
   
   
   #oppure
   
   
select p.ProductKey, sales.Productkey
from dimproduct p
LEFT Join factresellersales sales
on p.ProductKey = sales.ProductKey
where sales.ProductKey is null
and FinishedGoodsFlag =1;

#esercizio 5
# Esponi lʼelenco delle transazioni di vendita FactResellerSales) 
# indicando anche il nome del prodotto venduto DimProduct

select 
    F.SalesOrderNumber,
    F.SalesOrderLineNumber,
    F.OrderDate,
    F.ProductKey,
    P.EnglishProductName NomeProdotto,
    F.OrderQuantity,
    F.SalesAmount,
    F.TotalProductCost,
    (F.SalesAmount - F.TotalProductCost) AS Profitto
FROM 
    factresellersales F
INNER JOIN 
    dimproduct P
    ON F.ProductKey = P.ProductKey;
    
    # ESERCIZIO 6
    # Esponi lʼelenco delle transazioni di vendita indicando 
    # la categoria di appartenenza di ciascun prodotto venduto.
    
    
SELECT 
    f.SalesOrderNumber,
    f.SalesOrderLineNumber,
    f.OrderDate,
    p.EnglishProductName NomeP,
    c.EnglishProductCategoryName CateP,
    f.OrderQuantity,
    f.SalesAmount,
    f.TotalProductCost,
    (f.SalesAmount - f.TotalProductCost) AS Profitto
FROM 
    factresellersales f
INNER JOIN 
    dimproduct p
    ON f.ProductKey = p.ProductKey
INNER JOIN 
    dimproductsubcategory s
    ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
INNER JOIN 
    dimproductcategory c
    ON s.ProductCategoryKey = c.ProductCategoryKey;

    
    # ESERCIZIO 7
    
 describe dimreseller ;  
 
 # Esponi in output lʼelenco dei reseller indicando, 
 # per ciascun reseller, anche la sua area geografica

SELECT DISTINCT
    R.ResellerName,
    T.SalesTerritoryRegion AS Region,
    T.SalesTerritoryCountry AS Country
FROM 
    factresellersales AS F
INNER JOIN 
    dimreseller AS R ON F.ResellerKey = R.ResellerKey
INNER JOIN 
    dimsalesterritory AS T ON F.SalesTerritoryKey = T.SalesTerritoryKey;

