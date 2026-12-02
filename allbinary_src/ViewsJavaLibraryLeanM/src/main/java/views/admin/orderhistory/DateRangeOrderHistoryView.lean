-- Generated Code Do Not Modify
-- package views.admin.orderhistory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DateRangeOrderHistoryView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_DateRangeOrderHistoryView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "VIEWALLORDERS" (JV.str "View All")
    JR.setField this "VIEWORDERSINLASTHOUR" (JV.str "Last Hour")
    JR.setField this "VIEWORDERSINLASTDAY" (JV.str "Last Day")
    JR.setField this "VIEWORDERSINLASTWEEK" (JV.str "Last Week")
    JR.setField this "VIEWORDERSINLAST30DAYS" (JV.str "30 Days")
    JR.setField this "ON" (JV.str "on")
    JR.setField this "MAXLEN" (JR.asI (JV.int 15))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "dateType" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "DATETYPE")])
    JR.setField this "preprocessing" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSINGNAME")])
    JR.setField this "shipped" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "SHIPPEDNAME")])
    JR.setField this "partiallyShipped" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPEDNAME")])
    JR.setField this "processing" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "PROCESSINGNAME")])
    JR.setField this "cancelled" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "CANCELLEDNAME")])
    JR.setField this "fromYear" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "FROMYEAR")])
    JR.setField this "fromMonth" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "FROMMONTH")])
    JR.setField this "fromDay" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "FROMDAY")])
    JR.setField this "fromHour" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "FROMHOUR")])
    JR.setField this "toYear" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TOYEAR")])
    JR.setField this "toMonth" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TOMONTH")])
    JR.setField this "toDay" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TODAY")])
    JR.setField this "toHour" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "OrderHistoryData" "TOHOUR")])
    JR.setField this "command" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "GLOBALS2" "ADMINCOMMAND")])
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "DateRangeOrderHistoryView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "DateRangeOrderHistoryView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Attempt to View orders in (fromDate=")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "fromDate")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ",toDate=")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "toDate")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ") and status")])
            let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "view")])
            pure ()
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "OrderData" "ORDERS")])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "preprocessing") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "preprocessing") "compareTo_1" #[(<- JR.getField this "ON")]) (JV.int 0)))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(JV.str "Adding Preprocessing Orders"), this, (JV.str "toXmlNode")])
                pure ()
            let mut l_orderHistoryVector : JV := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "getOrders_3" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSING"), (<- JR.getField this "fromDate"), (<- JR.getField this "toDate")])
            let mut l_size : JV := (JR.asI (<- JR.call l_orderHistoryVector "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_orderHistory : JV := (<- JR.call l_orderHistoryVector "get_1" #[l_index])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_orderHistory "toXmlNode_1" #[l_document])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "shipped") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "shipped") "compareTo_1" #[(<- JR.getField this "ON")]) (JV.int 0)))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(JV.str "Adding Shipped Orders"), this, (JV.str "toXmlNode")])
                pure ()
            let mut l_orderHistoryVector : JV := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "getOrders_3" #[(<- JR.getStatic "OrderHistoryData" "SHIPPED"), (<- JR.getField this "fromDate"), (<- JR.getField this "toDate")])
            let mut l_size : JV := (JR.asI (<- JR.call l_orderHistoryVector "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_orderHistory : JV := (<- JR.call l_orderHistoryVector "get_1" #[l_index])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_orderHistory "toXmlNode_1" #[l_document])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "partiallyShipped") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "partiallyShipped") "compareTo_1" #[(<- JR.getField this "ON")]) (JV.int 0)))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(JV.str "Adding Partially Shipped Orders"), this, (JV.str "toDomNode")])
                pure ()
            let mut l_orderHistoryVector : JV := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "getOrders_3" #[(<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED"), (<- JR.getField this "fromDate"), (<- JR.getField this "toDate")])
            let mut l_size : JV := (JR.asI (<- JR.call l_orderHistoryVector "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_orderHistory : JV := (<- JR.call l_orderHistoryVector "get_1" #[l_index])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_orderHistory "toXmlNode_1" #[l_document])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "processing") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "processing") "compareTo_1" #[(<- JR.getField this "ON")]) (JV.int 0)))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(JV.str "Adding Processing Orders"), this, (JV.str "toXmlNode")])
                pure ()
            let mut l_orderHistoryVector : JV := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "getOrders_3" #[(<- JR.getStatic "OrderHistoryData" "PROCESSING"), (<- JR.getField this "fromDate"), (<- JR.getField this "toDate")])
            let mut l_size : JV := (JR.asI (<- JR.call l_orderHistoryVector "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_orderHistory : JV := (<- JR.call l_orderHistoryVector "get_1" #[l_index])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_orderHistory "toXmlNode_1" #[l_document])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "cancelled") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "cancelled") "compareTo_1" #[(<- JR.getField this "ON")]) (JV.int 0)))) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(JV.str "Adding Cancelled Orders"), this, (JV.str "view")])
                pure ()
            let mut l_orderHistoryVector : JV := (<- JR.call (<- JR.callStatic "OrderHistoryEntityFactory" "getInstance_0" #[]) "getOrders_3" #[(<- JR.getStatic "OrderHistoryData" "CANCELLED"), (<- JR.getField this "fromDate"), (<- JR.getField this "toDate")])
            let mut l_size : JV := (JR.asI (<- JR.call l_orderHistoryVector "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_orderHistory : JV := (<- JR.call l_orderHistoryVector "get_1" #[l_index])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_orderHistory "toXmlNode_1" #[l_document])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PREPROCESSINGNAME"), (<- JR.getStatic "OrderHistoryData" "PREPROCESSING")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PROCESSINGNAME"), (<- JR.getStatic "OrderHistoryData" "PROCESSING")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "CANCELLEDNAME"), (<- JR.getStatic "OrderHistoryData" "CANCELLED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPEDNAME"), (<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "OrderHistoryData" "SHIPPEDNAME"), (<- JR.getStatic "OrderHistoryData" "SHIPPED")])])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "GLOBALS2" "VIEWNAME"), (<- JR.getStatic "GLOBALS2" "VIEW")])])
        return l_node
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "DateRangeOrderHistoryView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "dateType") JV.null) (do pure ((<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "dateType") "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "TYPELONG")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "dateType") "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "TYPECAESAR")]) (JV.int 0))))))) then
            l_isValid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.ne (<- JR.getField this "dateType") JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "dateType") "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "TYPELONG")]) (JV.int 0)) then
                let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
                let mut l_currentTime : JV := (JR.asJ (<- JR.call l_calendar "getTimeInMillis_0" #[]))
                let mut l_rangeDate : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getField this "VIEWORDERSINLASTHOUR")]) (JV.int 0)) then
                    let mut l_oneHour : JV := (JR.asJ (<- JR.mul (<- JR.mul (JV.long 60) (JV.long 60)) (JV.long 1000)))
                    l_rangeDate := (<- JR.call (<- JR.new "Long" #[l_oneHour]) "toString_0" #[])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getField this "VIEWORDERSINLASTDAY")]) (JV.int 0)) then
                        let mut l_oneDay : JV := (JR.asJ (<- JR.mul (<- JR.mul (<- JR.mul (JV.long 24) (JV.long 60)) (JV.long 60)) (JV.long 1000)))
                        l_rangeDate := (<- JR.call (<- JR.new "Long" #[l_oneDay]) "toString_0" #[])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getField this "VIEWORDERSINLASTWEEK")]) (JV.int 0)) then
                            let mut l_oneWeek : JV := (JR.asJ (<- JR.mul (<- JR.mul (<- JR.mul (<- JR.mul (JV.long 7) (JV.long 24)) (JV.long 60)) (JV.long 60)) (JV.long 1000)))
                            l_rangeDate := (<- JR.call (<- JR.new "Long" #[l_oneWeek]) "toString_0" #[])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getField this "VIEWORDERSINLAST30DAYS")]) (JV.int 0)) then
                                let mut l_thirtyDays : JV := (JR.asJ (<- JR.mul (<- JR.mul (<- JR.mul (<- JR.mul (JV.long 30) (JV.long 24)) (JV.long 60)) (JV.long 60)) (JV.long 1000)))
                                l_rangeDate := (<- JR.call (<- JR.new "Long" #[l_thirtyDays]) "toString_0" #[])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getField this "VIEWALLORDERS")]) (JV.int 0)) then
                                    l_rangeDate := (<- JR.call (<- JR.new "Long" #[l_currentTime]) "toString_0" #[])
                                    pure ()
                let mut l_rangeDateLong : JV := (JR.asJ (<- JR.call (<- JR.new "Long" #[l_rangeDate]) "longValue_0" #[]))
                JR.setField this "fromDate" (<- JR.call (<- JR.new "Long" #[(<- JR.sub l_currentTime l_rangeDateLong)]) "toString_0" #[])
                let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[l_currentTime]) "toString_0" #[])])
                JR.setField this "toDate" l_time
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "dateType") "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "TYPECAESAR")]) (JV.int 0)) then
                    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
                    let _ := (<- JR.call (<- JR.callStatic "TimeUtil" "getInstance_0" #[]) "setCalendar_5" #[l_calendar, (<- JR.getField this "fromYear"), (<- JR.getField this "fromMonth"), (<- JR.getField this "fromDay"), (<- JR.getField this "fromHour")])
                    JR.setField this "fromDate" (<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])
                    let _ := (<- JR.call (<- JR.callStatic "TimeUtil" "getInstance_0" #[]) "setCalendar_5" #[l_calendar, (<- JR.getField this "toYear"), (<- JR.getField this "toMonth"), (<- JR.getField this "toDay"), (<- JR.getField this "toHour")])
                    JR.setField this "toDate" (<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])
                    pure ()
            if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "toDate")]) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "toDate") "length_0" #[]) (<- JR.getField this "MAXLEN")))) then
                l_isValid := (JV.bool false)
                pure ()
            if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "fromDate")]) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "fromDate") "length_0" #[]) (<- JR.getField this "MAXLEN")))) then
                l_isValid := (JV.bool false)
                pure ()
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Attempt to View orders in (fromDate=")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "fromDate")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ",toDate=")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "toDate")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ")")])
            let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "DateRangeOrderHistoryView" "commonStrings") "IS_VALID")])
            pure ()
        return l_isValid
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "put_4" #[(JV.str "Exception in validation"), this, (<- JR.getField (<- JR.getInherited this "DateRangeOrderHistoryView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_result : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "dateType") JV.null) (do pure ((<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "dateType") "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "TYPELONG")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call (<- JR.getField this "dateType") "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "TYPECAESAR")]) (JV.int 0))))))) then
            let _ := (<- JR.call l_result "append_1" #[(JV.str "DATETYPE not recognized")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "toDate")]) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "toDate") "length_0" #[]) (<- JR.getField this "MAXLEN")))) then
            let _ := (<- JR.call l_result "append_1" #[(JV.str "Invalid To Date")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "fromDate")]) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "fromDate") "length_0" #[]) (<- JR.getField this "MAXLEN")))) then
            let _ := (<- JR.call l_result "append_1" #[(JV.str "Invalid From Date")])
            pure ()
        return (<- JR.call l_result "toString_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DateRangeOrderHistoryView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex3
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HttpStoreComponentView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "DateRangeOrderHistoryView" "getPageContext_0" #[]) "getRequest_0" #[])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "DateRangeOrderHistoryView",
    javaName := "views.admin.orderhistory.DateRangeOrderHistoryView",
    super := "HttpStoreComponentView",
    interfaces := #["ValidationComponentInterface", "DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_DateRangeOrderHistoryView", JV.null), ("VIEWALLORDERS", JV.null), ("VIEWORDERSINLASTHOUR", JV.null), ("VIEWORDERSINLASTDAY", JV.null), ("VIEWORDERSINLASTWEEK", JV.null), ("VIEWORDERSINLAST30DAYS", JV.null), ("request", JV.null), ("shipped", JV.null), ("partiallyShipped", JV.null), ("processing", JV.null), ("preprocessing", JV.null), ("cancelled", JV.null), ("dateType", JV.null), ("toDate", JV.null), ("fromDate", JV.null), ("fromYear", JV.null), ("fromMonth", JV.null), ("fromDay", JV.null), ("fromHour", JV.null), ("toYear", JV.null), ("toMonth", JV.null), ("toDay", JV.null), ("toHour", JV.null), ("command", JV.null), ("ON", JV.null), ("MAXLEN", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DateRangeOrderHistoryView


