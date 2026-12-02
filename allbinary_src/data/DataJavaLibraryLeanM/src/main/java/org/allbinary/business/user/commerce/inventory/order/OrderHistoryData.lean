-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistoryData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OrderHistoryData",
    javaName := "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MAXIDLEN", (JR.asI (JV.int 19))), ("DATEDELTA", (JV.str "DATE_DELTA")), ("DATETYPE", (JV.str "DATE_TYPE")), ("TYPELONG", (JV.str "TYPE_LONG")), ("TYPECAESAR", (JV.str "TYPE_CAESAR")), ("TODATE", (JV.str "TO_DATE")), ("FROMHOUR", (JV.str "FROM_HOUR")), ("FROMDAY", (JV.str "FROM_DAY")), ("FROMMONTH", (JV.str "FROM_MONTH")), ("FROMYEAR", (JV.str "FROM_YEAR")), ("TOHOUR", (JV.str "TO_HOUR")), ("TODAY", (JV.str "TO_DAY")), ("TOMONTH", (JV.str "TO_MONTH")), ("TOYEAR", (JV.str "TO_YEAR")), ("ORDERHISTORY", (JV.str "ORDERHISTORY")), ("SHIPPEDDATE", (JV.str "ORDERHISTORY_SHIPPED_DATE")), ("ORDERDATE", (JV.str "ORDERHISTORY_ORDER_DATE")), ("TRANSDATE", (JV.str "ORDERHISTORY_TRANS_DATE")), ("CANCELDATE", (JV.str "ORDERHISTORY_CANCEL_DATE")), ("SHIPPEDDATEFORMATTED", (JV.str "ORDERHISTORY_SHIPPED_DATE_FORMATTED")), ("ORDERDATEFORMATTED", (JV.str "ORDERHISTORY_ORDER_DATE_FORMATTED")), ("TRANSDATEFORMATTED", (JV.str "ORDERHISTORY_TRANS_DATE_FORMATTED")), ("CANCELDATEFORMATTED", (JV.str "ORDERHISTORY_CANCEL_DATE_FORMATTED")), ("SUBTOTAL", (JV.str "ORDERHISTORY_SUB_TOTAL")), ("SHIPPINGCOST", (JV.str "ORDERHISTORY_SHIPPING_COST")), ("TAX", (JV.str "ORDERHISTORY_TAX")), ("TOTAL", (JV.str "ORDERHISTORY_TOTAL")), ("CANCELINFO", (JV.str "ORDERHISTORY_CANCEL_INFO")), ("CANCELTYPE", (JV.str "ORDERHISTORY_CANCEL_TYPE")), ("STATUS", (JV.str "ORDERHISTORY_STATUS")), ("PREPROCESSINGNAME", (JV.str "PREPROCESSING")), ("PROCESSINGNAME", (JV.str "PROCESSING")), ("CANCELLEDNAME", (JV.str "CANCELLED")), ("PARTIALLYSHIPPEDNAME", (JV.str "PARTIALLYSHIPPED")), ("SHIPPEDNAME", (JV.str "SHIPPED")), ("PREPROCESSING", (JV.str "Order Preprocessing")), ("PROCESSING", (JV.str "Order Processing")), ("CANCELLED", (JV.str "Order Cancelled")), ("PARTIALLYSHIPPED", (JV.str "Order Partially Shipped")), ("SHIPPED", (JV.str "Order Shipped")), ("SETSTATUS", (JV.str "Set Status"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistoryData


