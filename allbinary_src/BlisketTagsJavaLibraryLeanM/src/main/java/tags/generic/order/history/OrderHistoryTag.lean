-- Generated Code Do Not Modify
-- package tags.generic.order.history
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
        let mut l_anyType : JV := (<- JR.call (<- JR.new "OrderHistoryHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "OrderHistoryTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "OrderHistoryTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "setOrderStatus"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to view order table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_OrderHistoryTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderHistoryTag" "commonStrings") "EXCEPTION"), this, (JV.str "setOrderStatus()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "OrderHistoryTag" "setName_1" #[(JV.str "Basic Order History View")])
        let _ := (<- JR.callInherited this "OrderHistoryTag" "setObjectFile_1" #[(JV.str "views.generic.order.history.ValidationView")])
        if JR.truth (<- JR.ne (<- JR.callInherited this "OrderHistoryTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "OrderHistoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "OrderHistoryData" "SETSTATUS")]) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.callInherited this "OrderHistoryTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "OrderHistoryData" "STATUS"), (<- JR.getField this "status")])
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "OrderHistoryTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "setOrderStatus_0" #[])])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "OrderHistoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                    pure ()
                else
                    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "OrderHistoryTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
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
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OrderHistoryTag",
    javaName := "tags.generic.order.history.OrderHistoryTag",
    super := "StoreValidationTransformTag",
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


