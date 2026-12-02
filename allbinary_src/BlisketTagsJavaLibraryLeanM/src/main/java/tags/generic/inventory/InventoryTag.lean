-- Generated Code Do Not Modify
-- package tags.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InventoryTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_search_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "InventoryHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "InventoryTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "InventoryTag" "pageContext")])
        let mut l_addressHelperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "search"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "InventoryTag" "pageContext") "getOut_0" #[]) "print_1" #[l_result])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to search Inventory by keyword")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryTag" "commonStrings") "EXCEPTION"), this, (JV.str "search()"), l_e])
                pure ()
            try
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "InventoryTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_error (JV.str "<br>"))])
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "InventoryTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat (<- JR.concat (JV.str "Exception: ") l_e) (JV.str "<br>"))])
                pure ()
            catch jex1 =>
                if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                    let mut l_e2 : JV := jex1
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryTag") "put_4" #[(JV.str "Exception in Exception Handling"), this, (JV.str "search()"), l_e])
                        pure ()
                    pure ()
                else
                    throw jex1
            pure ()
        else
            throw jex0
    pure JV.null


def m_viewSummary_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "InventoryHelperFactory" #[]) "getInstance_2" #[(<- JR.callInherited this "InventoryTag" "getPropertiesHashMap_0" #[]), (<- JR.getInherited this "InventoryTag" "pageContext")])
        let mut l_helperClass : JV := (<- JR.call l_anyType "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "viewSummary"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "InventoryTag" "pageContext") "getOut_0" #[]) "print_1" #[l_result])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to View Summary")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryTag" "commonStrings") "EXCEPTION"), this, (JV.str "viewSummary()"), l_e])
                pure ()
            try
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "InventoryTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_error (JV.str "<br>"))])
                let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "InventoryTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat (<- JR.concat (JV.str "Exception: ") l_e) (JV.str "<br>"))])
                pure ()
            catch jex3 =>
                if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
                    let mut l_e2 : JV := jex3
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryTag") "put_4" #[(JV.str "Exception in Exception Handling"), this, (JV.str "viewSummary())"), l_e])
                        pure ()
                    pure ()
                else
                    throw jex3
            pure ()
        else
            throw jex2
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "SEARCH")]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "InventoryTag" "setName_1" #[(JV.str "Basic Search Inventory View")])
                let _ := (<- JR.callInherited this "InventoryTag" "setObjectFile_1" #[(JV.str "views.generic.inventory.AutoSearchValidationInventoryView")])
                let _ := (<- JR.call this "search_0" #[])
                return (JR.asI (<- JR.getInherited this "InventoryTag" "EVAL_BODY_INCLUDE"))
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEWSUMMARY")]) (JV.int 0)) then
                    let _ := (<- JR.callInherited this "InventoryTag" "setName_1" #[(JV.str "Basic Inventory View")])
                    let _ := (<- JR.callInherited this "InventoryTag" "setObjectFile_1" #[(JV.str "views.generic.inventory.AutoValidationInventoryView")])
                    let _ := (<- JR.call this "viewSummary_0" #[])
                    return (JR.asI (<- JR.getInherited this "InventoryTag" "EVAL_BODY_INCLUDE"))
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                        let _ := (<- JR.callInherited this "InventoryTag" "setName_1" #[(JV.str "Basic Inventory View")])
                        let _ := (<- JR.callInherited this "InventoryTag" "setObjectFile_1" #[(JV.str "views.generic.inventory.AutoValidationInventoryView")])
                        return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
                    else
                        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]))])
            pure ()
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["LicensingException"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "InventoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "InventoryTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "InventoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "InventoryTag" "SKIP_BODY"))
        else
            throw jex4
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventoryTag",
    javaName := "tags.generic.inventory.InventoryTag",
    super := "StoreValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_InventoryTag", JV.null)],
    statics := #[],
    methods := #[
        ("search_0", #[], false, m_search_0), 
        ("viewSummary_0", #[], false, m_viewSummary_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryTag


