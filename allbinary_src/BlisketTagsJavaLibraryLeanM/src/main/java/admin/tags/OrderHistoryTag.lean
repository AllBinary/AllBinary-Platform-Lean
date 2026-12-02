-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderHistoryTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OrderHistoryTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStatus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "status" l_value
    pure JV.null


def m_setOrderStatus_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_request : JV := (<- JR.call (<- JR.getInherited this "OrderHistoryTag" "pageContext") "getRequest_0" #[])
        let mut l_anyType : JV := (<- JR.call (<- JR.new "OrderHistoryRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "OrderHistoryTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "OrderHistoryTag" "pageContext")])
        if JR.truth (<- JR.eq (<- JR.getField this "status") JV.null) then
            let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
            let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "setOrderStatus"), JV.null])
            let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
            return l_result
        else
            let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
            let mut l_methodParams : JV := (<- JR.arrayOf "L" #[(<- JR.call (<- JR.getField this "status") "getClass_0" #[])])
            let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "setOrderStatus"), l_methodParams])
            let mut l_methodArgs : JV := (<- JR.arrayOf "L" #[(<- JR.getField this "status")])
            let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, l_methodArgs])
            return l_result
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to set Order Status")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryTag" "commonStrings") "EXCEPTION"), this, (JV.str "setOrderStatus()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "OrderHistoryTag" "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "OrderHistoryTag" "getCommand_0" #[]) JV.null) then
                let _ := (<- JR.call (<- JR.callInherited this "OrderHistoryTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), (<- JR.getField this "status")])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "OrderHistoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "SETSTATUS")]) (JV.int 0)) then
                    let _ := (<- JR.call this "setOrderStatus_0" #[])
                    pure ()
                else
                    return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "OrderHistoryTag" "SKIP_BODY"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "OrderHistoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "OrderHistoryTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "OrderHistoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "OrderHistoryTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "OrderHistoryTag" "setTagHelperFactory_1" #[(<- JR.new "OrderHistoryHelperFactory" #[])])
    let _ := (<- JR.callInherited this "OrderHistoryTag" "setTagRequestHelperFactory_1" #[(<- JR.new "OrderHistoryRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "OrderHistoryTag",
    javaName := "admin.tags.OrderHistoryTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_OrderHistoryTag", JV.null), ("status", JV.null)],
    statics := #[],
    methods := #[
        ("setStatus_1", #["String"], false, m_setStatus_1), 
        ("setOrderStatus_0", #[], false, m_setOrderStatus_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderHistoryTag


