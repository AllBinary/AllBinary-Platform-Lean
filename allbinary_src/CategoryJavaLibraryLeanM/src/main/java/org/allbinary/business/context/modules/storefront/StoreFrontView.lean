-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call (<- JR.getField this "storeFrontInterface") "toHashMap_0" #[])
    let mut l_storeFrontData : JV := (<- JR.callStatic "StoreFrontData" "getInstance_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontData "CURRENTHOMEHOSTNAME"), (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHomeHostName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontData "CURRENTHOMEHOSTNAMEPATH"), (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHomeHostNamePath_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontData "CURRENTHOSTNAME"), (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHostName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_storeFrontData "CURRENTHOSTNAMEPATH"), (<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHostNamePath_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "BasketData" "NAME"), (<- JR.call (<- JR.getField this "storeFrontInterface") "getBasketName_0" #[])])
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField l_storeFrontData "NAME"), l_hashMap])
    return l_node


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Constructing: StoreFrontView for: ") (<- JR.call l_storeFrontInterface "getName_0" #[])), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        pure ()
    JR.setField this "storeFrontInterface" l_storeFrontInterface
    pure this

initialize JR.registerClass {
    name := "StoreFrontView",
    javaName := "org.allbinary.business.context.modules.storefront.StoreFrontView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("storeFrontInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["StoreFrontInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontView


