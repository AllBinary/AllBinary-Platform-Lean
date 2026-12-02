-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingAddressTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ShippingAddressTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "value" l_value
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "ShippingAddressHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "ShippingAddressTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "ShippingAddressTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "set"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to set Shipping Address")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ShippingAddressTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ShippingAddressTag" "commonStrings") "EXCEPTION"), this, (JV.str "set()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_setToBillingAddress_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "ShippingAddressHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "ShippingAddressTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "ShippingAddressTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "setToBillingAddress"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed Setting Shipping address to Billing Address")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ShippingAddressTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ShippingAddressTag" "commonStrings") "EXCEPTION"), this, (JV.str "setShippingAddressToBillingAddress()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "ShippingAddressTag" "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "ShippingAddressTag" "getCommand_0" #[]) JV.null) then
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "ShippingAddressTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "ShippingAddressData" "SELECT")]) (JV.int 0)) then
                    let _ := (<- JR.call this "set_0" #[])
                    return (JR.asI (<- JR.getInherited this "ShippingAddressTag" "EVAL_BODY_INCLUDE"))
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "ShippingAddressTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "ShippingAddressData" "SETTOBILLINGADDRESS")]) (JV.int 0)) then
                        let _ := (<- JR.call this "setToBillingAddress_0" #[])
                        pure ()
                    else
                        return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "ShippingAddressTag" "SKIP_BODY"))
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "ShippingAddressTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ShippingAddressTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "ShippingAddressTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ShippingAddressTag" "SKIP_BODY"))
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "ShippingAddressTag" "setTagHelperFactory_1" #[(<- JR.new "ShippingAddressHelperFactory" #[])])
    let _ := (<- JR.callInherited this "ShippingAddressTag" "setTagRequestHelperFactory_1" #[(<- JR.new "ShippingAddressHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "ShippingAddressTag",
    javaName := "admin.tags.ShippingAddressTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_ShippingAddressTag", JV.null), ("value", JV.null)],
    statics := #[],
    methods := #[
        ("setValue_1", #["String"], false, m_setValue_1), 
        ("set_0", #[], false, m_set_0), 
        ("setToBillingAddress_0", #[], false, m_setToBillingAddress_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingAddressTag


