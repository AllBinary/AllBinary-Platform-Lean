-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasketRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    JR.setField this "MAX" (JR.asI (JV.int 200))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "id" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    JR.setField this "num" (<- JR.call (<- JR.getField this "request") "getParameter_1" #[(<- JR.getStatic "BasketData" "ITEMTOTALINBASKET")])
    pure JV.null


def m_addItemToBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "id") JV.null) (do pure (<- JR.ne (<- JR.getField this "num") JV.null))) then
            let mut l_basket : JV := (<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[]) "getBasket_0" #[])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getField this "id")]) JV.null) then
                return (JV.bool false)
            let _ := (<- JR.call l_basket "addItem_2" #[(<- JR.getField this "id"), (<- JR.getField this "num")])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Successfully added item to Basket"), this, (JV.str "addItemToBasket()")])
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "addItemToBasket()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_removeItemFromBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.getField this "id") JV.null) then
            let mut l_basket : JV := (<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[]) "getBasket_0" #[])
            let _ := (<- JR.call l_basket "removeItem_1" #[(<- JR.getField this "id")])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Successfully removed item from Basket"), this, (JV.str "removeItemFromBasket()")])
            pure ()
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "removeItemFromBasket()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_adjustBasket_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_basket : JV := (<- JR.call (<- JR.call (<- JR.getField this "weblisketSession") "getOrder_0" #[]) "getBasket_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "id") JV.null) (do pure (<- JR.ne (<- JR.getField this "num") JV.null))) then
            let _ := (<- JR.call l_basket "adjustItem_2" #[(<- JR.getField this "id"), (<- JR.getField this "num")])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Successfull Adjusted Basket"), this, (JV.str "adjustBasket()")])
            pure ()
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "adjustBasket()"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    JR.setField this "propertiesHashMap" l_propertiesHashMap
    JR.setField this "pageContext" l_pageContext
    JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
    let mut l_storeName : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.ne l_storeName JV.null) then
        JR.setField this "storeFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
        pure ()
    else
        JR.setField this "storeFrontInterface" (<- JR.new "StoreFront" #[])
        pure ()
    JR.setField this "weblisketSession" (<- JR.new "WeblisketSession" #[l_propertiesHashMap, l_pageContext])
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "BasketRequestHelper",
    javaName := "admin.taghelpers.BasketRequestHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("basicItemData", JV.null), ("weblisketSession", JV.null), ("storeFrontInterface", JV.null), ("propertiesHashMap", JV.null), ("pageContext", JV.null), ("request", JV.null), ("id", JV.null), ("num", JV.null), ("MAX", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("addItemToBasket_0", #[], false, m_addItemToBasket_0), 
        ("removeItemFromBasket_0", #[], false, m_removeItemFromBasket_0), 
        ("adjustBasket_0", #[], false, m_adjustBasket_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasketRequestHelper


