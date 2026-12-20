let
    Source = Raw_DataCo,
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Days for shipping (real)", "Days for shipment (scheduled)", "Delivery Status", "Category Name", "Customer Id", "Customer Segment", "Market", "Order Country", "order date (DateOrders)", "Order Id", "Order Item Discount", "Order Item Id", "Order Item Quantity", "Sales", "Order Item Total", "Order Profit Per Order", "Order Region", "Order Status", "Product Name", "shipping date (DateOrders)", "Shipping Mode"}),
    #"Changed Type" = Table.TransformColumnTypes(#"Removed Other Columns",{{"Days for shipping (real)", Int64.Type}, {"Days for shipment (scheduled)", Int64.Type}, {"Customer Id", Int64.Type}}),
    #"Changed Type with Locale" = Table.TransformColumnTypes(#"Changed Type", {{"order date (DateOrders)", type datetime}}, "en-US"),
    #"Changed Type1" = Table.TransformColumnTypes(#"Changed Type with Locale",{{"Order Id", Int64.Type}, {"Order Item Discount", type number}, {"Order Item Id", Int64.Type}, {"Order Item Quantity", Int64.Type}, {"Sales", type number}, {"Order Item Total", type number}, {"Order Profit Per Order", type number}}),
    #"Changed Type with Locale1" = Table.TransformColumnTypes(#"Changed Type1", {{"shipping date (DateOrders)", type datetime}}, "en-US"),
    #"Changed Type2" = Table.TransformColumnTypes(#"Changed Type with Locale1",{{"shipping date (DateOrders)", type date}, {"order date (DateOrders)", type date}}),
    #"Added Custom" = Table.AddColumn(#"Changed Type2", "DaysLate", each List.Max({0, [#"Days for shipping (real)"] - [#"Days for shipment (scheduled)"]}), Int64.Type),
    #"Added Custom1" = Table.AddColumn(#"Added Custom", "DeliveryResult", each if [Delivery Status] = "Shipping canceled" then "Cancelled" else if [DaysLate] > 0 then "Late" else "On Time", type text),
    #"Filtered Rows" = Table.SelectRows(#"Added Custom1", each [#"order date (DateOrders)"] <= #date(2017, 12, 31))
in
    #"Filtered Rows"