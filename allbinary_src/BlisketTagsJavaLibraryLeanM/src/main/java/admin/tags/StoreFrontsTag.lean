-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontsTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreFrontsTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_generateSelect_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getTagHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "StoreFrontsTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "StoreFrontsTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "generateSelect"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to generate storefronts select")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreFrontsTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsTag" "commonStrings") "EXCEPTION"), this, (JV.str "generateSelect()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_install_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getTagRequestHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "StoreFrontsTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "StoreFrontsTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "install"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to generate storefronts select")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreFrontsTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsTag" "commonStrings") "EXCEPTION"), this, (JV.str "generateSelect()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_sendStoreCreatedEmails_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getTagRequestHelperFactoryInterface_0" #[]) "getInstance_2" #[(<- JR.callInherited this "StoreFrontsTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "StoreFrontsTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "sendStoreCreatedEmails"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to send email")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreFrontsTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontsTag" "commonStrings") "EXCEPTION"), this, (JV.str "sendStoreCreatedEmails()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "StoreFrontsTag" "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "StoreFrontsTag" "getCommand_0" #[]) JV.null) then
                let mut l_storeFrontData : JV := (<- JR.callStatic "StoreFrontData" "getInstance_0" #[])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField l_storeFrontData "SELECT")]) (JV.int 0)) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "StoreFrontsTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "generateSelect_0" #[])])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField l_storeFrontData "INSTALL")]) (JV.int 0)) then
                        let _ := (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getPropertiesHashMap_0" #[]) "put_2" #[(JV.str "current"), (<- JR.callInherited this "StoreFrontsTag" "getCurrent_0" #[])])
                        let _ := (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getPropertiesHashMap_0" #[]) "put_2" #[(JV.str "total"), (<- JR.callInherited this "StoreFrontsTag" "getTotal_0" #[])])
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getCurrent_0" #[]) "intValue_0" #[]) (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getTotal_0" #[]) "intValue_0" #[])) then
                            return (JR.asI (<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE"))
                        let _ := (<- JR.call this "install_0" #[])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "StoreFrontsTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField l_storeFrontData "INSTALL_COMPLETE")]) (JV.int 0)) then
                            let _ := (<- JR.call this "sendStoreCreatedEmails_0" #[])
                            pure ()
                        else
                            return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "StoreFrontsTag" "SKIP_BODY"))
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["LicensingException"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "StoreFrontsTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreFrontsTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "StoreFrontsTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreFrontsTag" "SKIP_BODY"))
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "StoreFrontsTag" "setTagHelperFactory_1" #[(<- JR.new "StoreFrontsHelperFactory" #[])])
    let _ := (<- JR.callInherited this "StoreFrontsTag" "setTagRequestHelperFactory_1" #[(<- JR.new "StoreFrontsRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "StoreFrontsTag",
    javaName := "admin.tags.StoreFrontsTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_StoreFrontsTag", JV.null)],
    statics := #[],
    methods := #[
        ("generateSelect_0", #[], false, m_generateSelect_0), 
        ("install_0", #[], false, m_install_0), 
        ("sendStoreCreatedEmails_0", #[], false, m_sendStoreCreatedEmails_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontsTag


