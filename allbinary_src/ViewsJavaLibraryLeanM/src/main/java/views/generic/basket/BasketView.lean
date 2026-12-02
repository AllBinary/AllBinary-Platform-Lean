-- Generated Code Do Not Modify
-- package views.generic.basket
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasketView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasketView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_inventoryEntity : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
        let mut l_basketInterface : JV := (<- JR.call (<- JR.call (<- JR.callInherited this "BasketView" "getWeblisketSession_0" #[]) "getOrder_0" #[]) "getBasket_0" #[])
        let mut l_basketNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "BasketData" "BASKET")])
        let mut l_itemsAndNumberInBasket : JV := (<- JR.call l_basketInterface "getItems_0" #[])
        let mut l_numberOfResults : JV := (JR.asI (JV.int 1))
        let mut l_items : JV := (<- JR.call l_itemsAndNumberInBasket "keySet_0" #[])
        let mut l_productArray : JV := (<- JR.call l_items "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_productArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_product : JV := (<- JR.new "String" #[(<- JR.aget l_productArray l_index)])
                let mut l_itemInterface : JV := (<- JR.call l_inventoryEntity "getItem_1" #[l_product])
                if JR.truth (<- JR.ne l_itemInterface JV.null) then
                    let mut l_basicItemView : JV := (<- JR.new "BasicItemView" #[l_itemInterface, (<- JR.new "BasicArrayListD" #[])])
                    let mut l_node : JV := (<- JR.call l_basicItemView "toXmlNode_1" #[l_document])
                    let mut l_numberInBasket : JV := (<- JR.call (<- JR.call l_basketInterface "getNumberOf_1" #[l_product]) "toString_0" #[])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "BasketData" "ITEMTOTALINBASKET"), l_numberInBasket])])
                    let mut l_itemPrice : JV := (<- JR.call l_itemInterface "getPrice_0" #[])
                    let mut l_itemTotal : JV := (<- JR.new "Money" #[l_itemPrice])
                    let _ := (<- JR.call l_itemTotal "multiply_1" #[(<- JR.call (<- JR.call l_basketInterface "getNumberOf_1" #[l_product]) "intValue_0" #[])])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "BasketData" "ITEMTOTAL"), (<- JR.call l_itemTotal "toString_0" #[])])])
                    let _ := (<- JR.call l_basketNode "appendChild_1" #[l_node])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField this "logUtil_BasketView") "putF_3" #[(<- JR.concat (JV.str "Product Failed: ") l_product), this, (JV.str "toXmlNode")])
                    pure ()
                l_numberOfResults := (JR.inc l_numberOfResults)
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_totalNumberNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "SearchData" "TOTAL_NUMBER_ITEMS")])
        let mut l_totalNumberTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.call l_basketInterface "getNumberOfItems_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_totalNumberNode "appendChild_1" #[l_totalNumberTextNode])
        let mut l_totalWeightNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "BasketData" "TOTALWEIGHT")])
        let mut l_totalWeightTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.call l_basketInterface "getTotalWeight_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_totalWeightNode "appendChild_1" #[l_totalWeightTextNode])
        let mut l_subTotalNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "BasketData" "SUBTOTAL")])
        let mut l_subTotalTextNode : JV := (<- JR.call l_document "createTextNode_1" #[(<- JR.call (<- JR.call l_basketInterface "getSubTotal_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_subTotalNode "appendChild_1" #[l_subTotalTextNode])
        let _ := (<- JR.call l_basketNode "appendChild_1" #[l_totalNumberNode])
        let _ := (<- JR.call l_basketNode "appendChild_1" #[l_totalWeightNode])
        let _ := (<- JR.call l_basketNode "appendChild_1" #[l_subTotalNode])
        return l_basketNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasketView") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "BasketView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasketView") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasketView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "request" (<- JR.call (<- JR.callInherited this "BasketView" "getPageContext_0" #[]) "getRequest_0" #[])
    pure this

initialize JR.registerClass {
    name := "BasketView",
    javaName := "views.generic.basket.BasketView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_BasketView", JV.null), ("request", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasketView


