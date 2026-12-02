-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CategoryTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setXsl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "xsl" l_value
    pure JV.null


def m_viewCategory_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "CategoryRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "CategoryTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "CategoryTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "viewCategory"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to view a Category")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryTag" "commonStrings") "EXCEPTION"), this, (JV.str "viewCategory()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_viewCategories_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "CategoryRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "CategoryTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "CategoryTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "viewCategories"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to view a Categories")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryTag" "commonStrings") "EXCEPTION"), this, (JV.str "viewCategories()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "CategoryTag" "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "CategoryTag" "getCommand_0" #[]) JV.null) then
                let _ := (<- JR.call (<- JR.callInherited this "CategoryTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "TEMPLATEFILENAME"), (<- JR.getField this "xsl")])
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "CategoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "VIEW")]) (JV.int 0)) then
                    let mut l_output : JV := (<- JR.call this "viewCategory_0" #[])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "CategoryTag" "pageContext") "getOut_0" #[]) "print_1" #[l_output])
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "CategoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "VIEW")]) (JV.int 0)) then
                        let mut l_output : JV := (<- JR.call this "viewCategories_0" #[])
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "CategoryTag" "pageContext") "getOut_0" #[]) "print_1" #[l_output])
                            pure ()
                        pure ()
                    else
                        return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
                pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "CategoryTag" "SKIP_BODY"))
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "CategoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "CategoryTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "CategoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "CategoryTag" "SKIP_BODY"))
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "CategoryTag" "setTagHelperFactory_1" #[(<- JR.new "CategoryHelperFactory" #[])])
    let _ := (<- JR.callInherited this "CategoryTag" "setTagRequestHelperFactory_1" #[(<- JR.new "CategoryRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "CategoryTag",
    javaName := "admin.tags.CategoryTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_CategoryTag", JV.null), ("xsl", JV.null)],
    statics := #[],
    methods := #[
        ("setXsl_1", #["String"], false, m_setXsl_1), 
        ("viewCategory_0", #[], false, m_viewCategory_0), 
        ("viewCategories_0", #[], false, m_viewCategories_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryTag


