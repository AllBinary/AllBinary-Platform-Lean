-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasketHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "MAX" (JR.asI (JV.int 200))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isBasketEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_basket : JV := (<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[]) "getBasket_0" #[])
        if JR.truth (<- JR.le (<- JR.call (<- JR.call l_basket "getNumberOfItems_0" #[]) "intValue_0" #[]) (JV.int 0)) then
            return (JV.bool true)
        else
            return (JV.bool false)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketHelper" "commonStrings") "EXCEPTION"), this, (JV.str "isBasketEmpty()"), l_e])
                pure ()
            return (JV.bool true)
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "propertiesHashMap" l_hashMap
    JR.setField this "pageContext" l_pageContext
    let mut l_storeName : JV := (<- JR.call (<- JR.getField this "propertiesHashMap") "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        pure ()
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_hashMap, l_pageContext])
    pure this

initialize JR.registerClass {
    name := "BasketHelper",
    javaName := "admin.taghelpers.BasketHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("weblisketSession", JV.null), ("storeFrontInterface", JV.null), ("propertiesHashMap", JV.null), ("pageContext", JV.null), ("MAX", (JV.int 0))],
    statics := #[],
    methods := #[
        ("isBasketEmpty_0", #[], false, m_isBasketEmpty_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasketHelper


