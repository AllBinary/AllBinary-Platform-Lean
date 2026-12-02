-- Generated Code Do Not Modify
-- package views.generic.order
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "ValidationView" "order") "isIdValid_0" #[]) (JV.bool false)) then
            return (JV.bool false)
        else
            JR.setInherited this "ValidationView" "orderHistory" (<- JR.callStatic "OrderHistoryFactory" "getInstance_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "ValidationView" "orderHistory") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getInherited this "ValidationView" "orderHistory") "isValid_0" #[]) (JV.bool false)))) then
                return (JV.bool false)
            let mut l_orderItems : JV := (<- JR.new "OrderItemsEntity" #[])
            JR.setInherited this "ValidationView" "basketReview" (<- JR.call l_orderItems "getBasketReview_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "ValidationView" "basketReview") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getInherited this "ValidationView" "basketReview") "isValid_0" #[]) (JV.bool false)))) then
                return (JV.bool false)
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationView") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "ValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "ValidationView" "order") "isIdValid_0" #[]) (JV.bool false)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getIdValidationInfo_0" #[])])
            pure ()
        else
            JR.setInherited this "ValidationView" "orderHistory" (<- JR.callStatic "OrderHistoryFactory" "getInstance_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
            if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "ValidationView" "orderHistory") JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.getInherited this "ValidationView" "orderHistory") "isValid_0" #[]) (JV.bool false)))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Order History data error for: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br />")])
                pure ()
            let mut l_orderItems : JV := (<- JR.new "OrderItemsEntity" #[])
            JR.setInherited this "ValidationView" "basketReview" (<- JR.call l_orderItems "getBasketReview_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
            if JR.truth (<- JR.eq (<- JR.getInherited this "ValidationView" "basketReview") JV.null) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Order Items data error - does not exist for: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br />")])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getInherited this "ValidationView" "basketReview") "isValid_0" #[]) (JV.bool false)) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Order Items data error - not valid for: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "ValidationView" "order") "getId_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br />")])
                    pure ()
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "OrderView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "OrderView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ValidationView",
    javaName := "views.generic.order.ValidationView",
    super := "OrderView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_ValidationView", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ValidationView


