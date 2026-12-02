-- Generated Code Do Not Modify
-- package views.generic.basket.mini
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MiniBasketView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_MiniBasketView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_basketInterface : JV := (<- JR.call (<- JR.call (<- JR.callInherited this "MiniBasketView" "getWeblisketSession_0" #[]) "getOrder_0" #[]) "getBasket_0" #[])
        let mut l_basketNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "BasketData" "BASKET")])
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
                let _ := (<- JR.call (<- JR.getField this "logUtil_MiniBasketView") "put_4" #[(<- JR.getField (<- JR.getInherited this "MiniBasketView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "MiniBasketView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_MiniBasketView") "put_4" #[(<- JR.getField (<- JR.getInherited this "MiniBasketView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MiniBasketView",
    javaName := "views.generic.basket.mini.MiniBasketView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_MiniBasketView", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MiniBasketView


