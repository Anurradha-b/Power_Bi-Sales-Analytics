// Optional Power Query M example. In Power BI, use Get Data > Text/CSV first,
// then open Advanced Editor if you want to adapt this query.
// Replace the file path with the location of sales_data.csv on your computer.
let
    Source = Csv.Document(
        File.Contents("C:\\YOUR_FOLDER\\sales_data.csv"),
        [Delimiter=",", Columns=14, Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(PromotedHeaders,{
        {"OrderID", type text}, {"OrderDate", type date},
        {"Region", type text}, {"City", type text},
        {"Category", type text}, {"Product", type text},
        {"SalesChannel", type text}, {"CustomerSegment", type text},
        {"Quantity", Int64.Type}, {"UnitPrice", type number},
        {"DiscountPct", Percentage.Type}, {"SalesAmount", Currency.Type},
        {"CostAmount", Currency.Type}, {"ProfitAmount", Currency.Type}
    }),
    RemovedBlankOrders = Table.SelectRows(ChangedTypes, each [OrderID] <> null and [OrderID] <> "")
in
    RemovedBlankOrders
