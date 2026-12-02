-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OrderTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setCommand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    JR.setField this "command" l_command
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "OrderHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "OrderTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "OrderTag" "commonStrings") "PROCESS"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to Process Order: ")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderTag" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "OrderTag" "commonStrings") "PROCESS"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_setPaymentGateway_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "OrderHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "OrderTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "setPaymentGateway"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to setPaymentGateway for Order")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OrderTag" "commonStrings") "EXCEPTION"), this, (JV.str "setPaymentGateway()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.getField this "command") JV.null) then
            JR.setField this "propertiesHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
            let _ := (<- JR.call (<- JR.getField this "propertiesHashMap") "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "PROCESS")]) (JV.int 0)) then
                let _ := (<- JR.call this "process_0" #[])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])]) (JV.int 0)) then
                    if JR.truth (<- JR.eq (<- JR.call this "setPaymentGateway_0" #[]) (JV.bool true)) then
                        return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                    pure ()
            pure ()
        return (JR.asI (<- JR.getStatic "TagSupport" "SKIP_BODY"))
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "OrderTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "OrderTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "OrderTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "OrderTag" "SKIP_BODY"))
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OrderTag",
    javaName := "admin.tags.OrderTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("command", JV.null), ("storeName", JV.null), ("propertiesHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("process_0", #[], false, m_process_0), 
        ("setPaymentGateway_0", #[], false, m_setPaymentGateway_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OrderTag


