-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setPaymentGateway_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_paymentGatewayBoolean : JV := (JV.bool false)
        let mut l_orderInterface : JV := (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[])
        let mut l_requestPaymentGateway : JV := (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_requestPaymentGateway])) then
            let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setPaymentMethod_1" #[l_requestPaymentGateway])
            let _ := (<- JR.call l_orderInterface "setPaymentMethod_1" #[l_requestPaymentGateway])
            l_paymentGatewayBoolean := (JV.bool true)
            pure ()
        let mut l_paymentGatewayEntityInterface : JV := (<- JR.callStatic "PaymentGatewayEntityFactory" "getInstance_0" #[])
        let mut l_paymentTypeVector : JV := (<- JR.call l_paymentGatewayEntityInterface "findPaymentTypeVectorByStore_1" #[(<- JR.call (<- JR.getField this "weblisketSession") "getStoreName_0" #[])])
        if JR.truth (<- JR.eq (<- JR.call l_paymentTypeVector "size_0" #[]) (JV.int 1)) then
            let mut l_paymentType : JV := (<- JR.call l_paymentTypeVector "get_1" #[(JV.int 0)])
            let mut l_paymentGatewayInterface : JV := (<- JR.call l_paymentGatewayEntityInterface "getPaymentGatewayInterface_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getStoreName_0" #[]), l_paymentType])
            let mut l_paymentGateway : JV := (<- JR.call l_paymentGatewayInterface "getName_0" #[])
            let _ := (<- JR.call (<- JR.getField this "weblisketSession") "setPaymentMethod_1" #[l_paymentGateway])
            let _ := (<- JR.call l_orderInterface "setPaymentMethod_1" #[l_paymentGateway])
            l_paymentGatewayBoolean := (JV.bool true)
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Successfully set PaymentGateway Order: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_orderInterface "getId_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_orderInterface "getPaymentMethod_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "setPaymentGateway()")])
            pure ()
        return l_paymentGatewayBoolean
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Failed to set PaymentGateway for Order: ")])
                try
                    let mut l_orderInterface : JV := (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[])
                    if JR.truth (<- JR.ne l_orderInterface JV.null) then
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_orderInterface "getId_0" #[])])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_orderInterface "getPaymentMethod_0" #[])])
                        pure ()
                    pure ()
                catch jex1 =>
                    if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                        let mut l_ex : JV := jex1
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Exception Getting")])
                        pure ()
                    else
                        throw jex1
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "setPaymentGateway()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_order : JV := (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[])
        let _ := (<- JR.call l_order "setStoreName_1" #[(<- JR.call (<- JR.getField this "storeFrontInterface") "getName_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.callStatic "OrderProcessorUtil" "getInstance_0" #[]) "process_2" #[(<- JR.call (<- JR.getField this "weblisketSession") "getUserName_0" #[]), l_order])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Successfully Processed Order: ") l_result), this, (JV.str "processOrder()")])
            pure ()
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Failed to Process Order: ")])
            try
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[]) "getId_0" #[])])
                pure ()
            catch jex3 =>
                if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
                    let mut l_ex : JV := jex3
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Exception Getting Id")])
                    pure ()
                else
                    throw jex3
            let mut l_error : JV := (<- JR.call l_stringBuffer "toString_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "OrderHelper" "commonStrings") "PROCESS"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "propertiesHashMap" l_propertiesHashMap
    JR.setField this "pageContext" l_pageContext
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let mut l_storeName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_storeName])) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        pure ()
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getField this "pageContext")])
    pure this

initialize JR.registerClass {
    name := "OrderHelper",
    javaName := "admin.taghelpers.OrderHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("storeFrontInterface", JV.null), ("propertiesHashMap", JV.null), ("pageContext", JV.null), ("request", JV.null)],
    statics := #[],
    methods := #[
        ("setPaymentGateway_0", #[], false, m_setPaymentGateway_0), 
        ("process_0", #[], false, m_process_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHelper


