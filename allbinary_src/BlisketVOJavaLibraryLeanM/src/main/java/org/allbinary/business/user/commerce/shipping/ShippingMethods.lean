-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingMethods

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingVector")


def m_getShippingInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_shipping : JV := JV.null
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "shippingVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_shipping := (<- JR.call (<- JR.getField this "shippingVector") "get_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call l_name "compareTo_1" #[(<- JR.call l_shipping "getName_0" #[])]) (JV.int 0)) then
                return l_shipping
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_error : JV := (<- JR.concat (JV.str "Error Finding Shipping: ") l_name)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SHIPPINGERROR")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getShippingInterface(String name)")])
        pure ()
    throw (<- JR.new "Exception" #[l_error])


def m_getDefault_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "defaultShippingMethodInterface")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "defaultShippingMethodInterface" (<- JR.call (<- JR.new "ShippingMethodsFactory" #[l_abeClientInformation, l_storeFrontInterface]) "getDefaultInstance_0" #[])
    JR.setField this "shippingVector" (<- JR.call (<- JR.new "ShippingMethodsFactory" #[l_abeClientInformation, l_storeFrontInterface]) "getInstance_0" #[])
    pure this

initialize JR.registerClass {
    name := "ShippingMethods",
    javaName := "org.allbinary.business.user.commerce.shipping.ShippingMethods",
    super := "Object",
    interfaces := #["ShippingMethodsInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("shippingVector", JV.null), ("defaultShippingMethodInterface", JV.null)],
    statics := #[],
    methods := #[
        ("get_0", #[], false, m_get_0), 
        ("getShippingInterface_1", #["String"], false, m_getShippingInterface_1), 
        ("getDefault_0", #[], false, m_getDefault_0), 
        ("jinit_2", #["AbeClientInformationInterface", "StoreFrontInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingMethods


