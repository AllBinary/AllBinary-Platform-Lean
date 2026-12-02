-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasketTag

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


def m_isBasketEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "BasketHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "BasketTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "isBasketEmpty"), JV.null])
        let mut l_emptyBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_emptyBoolean "booleanValue_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketTag" "commonStrings") "EXCEPTION"), this, (JV.str "isBasketEmpty()"), l_e])
                pure ()
            return (JV.bool true)
        else
            throw jex0
    pure JV.null


def m_addItemToBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "BasketRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "BasketTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "addItemToBasket"), JV.null])
        let mut l_emptyBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_emptyBoolean "booleanValue_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to add item from Basket")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketTag" "commonStrings") "EXCEPTION"), this, (JV.str "addItemToBasket()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_removeItemFromBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "BasketRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "BasketTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "removeItemFromBasket"), JV.null])
        let mut l_emptyBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_emptyBoolean "booleanValue_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to remove item from Basket")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketTag" "commonStrings") "EXCEPTION"), this, (JV.str "removeItemFromBasket()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_adjustBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.new "BasketRequestHelperFactory" #[]) "getInstance_2" #[(<- JR.getField this "propertiesHashMap"), (<- JR.getInherited this "BasketTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "adjustBasket"), JV.null])
        let mut l_emptyBoolean : JV := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (<- JR.call l_emptyBoolean "booleanValue_0" #[])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["LicensingException"]) then
            let mut l_e : JV := jex3
            throw l_e
        else if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to Adjust Basket")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketTag" "commonStrings") "EXCEPTION"), this, (JV.str "adjustBasket()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex3
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.getField this "command") JV.null) then
            JR.setField this "propertiesHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
            let _ := (<- JR.call (<- JR.getField this "propertiesHashMap") "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "BasketData" "INSERT")]) (JV.int 0)) then
                if JR.truth (JR.not (<- JR.call this "addItemToBasket_0" #[])) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "BasketTag" "pageContext") "getOut_0" #[]) "println_1" #[(JV.str "Item is not currently being sold.<p/>")])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "BasketData" "DELETE")]) (JV.int 0)) then
                    let _ := (<- JR.call this "removeItemFromBasket_0" #[])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "BasketData" "ADJUST")]) (JV.int 0)) then
                        let _ := (<- JR.call this "adjustBasket_0" #[])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "command") "compareTo_1" #[(<- JR.getStatic "BasketData" "ISEMPTY")]) (JV.int 0)) then
                            if JR.truth (<- JR.call this "isBasketEmpty_0" #[]) then
                                return (JR.asI (<- JR.getInherited this "BasketTag" "EVAL_BODY_INCLUDE"))
                            else
                                return (JR.asI (<- JR.getInherited this "BasketTag" "SKIP_BODY"))
                            pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "BasketTag" "SKIP_BODY"))
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["LicensingException"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "BasketTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "BasketTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "BasketTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "BasketTag" "SKIP_BODY"))
        else
            throw jex4
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasketTag",
    javaName := "admin.tags.BasketTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("command", JV.null), ("storeName", JV.null), ("propertiesHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("isBasketEmpty_0", #[], false, m_isBasketEmpty_0), 
        ("addItemToBasket_0", #[], false, m_addItemToBasket_0), 
        ("removeItemFromBasket_0", #[], false, m_removeItemFromBasket_0), 
        ("adjustBasket_0", #[], false, m_adjustBasket_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasketTag


