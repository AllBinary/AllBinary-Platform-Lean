-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.shipping
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ShippingMethodsFactory

def jstaticinit0 (this : JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_sep : JV := (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "generic")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "shipping")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    JR.setStatic "ShippingMethodsFactory" "SHIPPINGMETHODSFILEPATHSTRING" (<- JR.call l_stringBuffer "toString_0" #[])
    pure JV.null

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "shippingVector")


def m_getDefaultInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "defaultShippingMethodInterface")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_sep : JV := (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFrontInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_sep])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "ShippingMethodsFactory" "SHIPPINGMETHODSFILEPATHSTRING")])
    let mut l_abPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getStatic "ShippingMethodsFactory" "SHIPPINGMETHODSFILENAME")])
    let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[l_abPath])
    JR.setField this "document" (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])
    JR.setField this "shippingVector" (<- JR.new "BasicArrayListD" #[])
    let mut l_nodeList : JV := (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getStatic "ShippingMethodsData" "NAME")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            let mut l_shippingMethodNodeChildren : JV := (<- JR.call l_node "getChildNodes_0" #[])
            let mut l_shippingMethodNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "ShippingMethodData" "NAME"), l_shippingMethodNodeChildren])
            let mut l_classNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DynamicObjectData" "NAME"), (<- JR.call l_shippingMethodNameNode "getChildNodes_0" #[])])
            let mut l_shippingMethodClassName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_classNameNode])
            let mut l_shippingMethodInterface : JV := (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_shippingMethodClassName])
            let _ := (<- JR.call (<- JR.getField this "shippingVector") "add_1" #[l_shippingMethodInterface])
            let mut l_defaultShippingMethodNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "ShippingMethodData" "DEFAULT"), (<- JR.call l_shippingMethodNameNode "getChildNodes_0" #[])])
            let mut l_defaultShippingMethodNameNodeValue : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_defaultShippingMethodNameNode])
            if JR.truth (<- JR.cand (<- JR.ne l_defaultShippingMethodNameNodeValue JV.null) (do pure (<- JR.eq (<- JR.call l_defaultShippingMethodNameNodeValue "compareTo_1" #[(<- JR.getStatic "ShippingMethodData" "DEFAULT")]) (JV.int 0)))) then
                JR.setField this "defaultShippingMethodInterface" l_shippingMethodInterface
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.lt (<- JR.call (<- JR.getField this "shippingVector") "size_0" #[]) (JV.int 1)) then
        JR.setField this "defaultShippingMethodInterface" (<- JR.new "BasicWeightShippingModuleView" #[])
        let _ := (<- JR.call (<- JR.getField this "shippingVector") "add_1" #[(<- JR.getField this "defaultShippingMethodInterface")])
        let _ := (<- JR.call (<- JR.getField this "shippingVector") "add_1" #[(<- JR.new "NoShippingModuleView" #[])])
        pure ()
    pure this

initialize JR.registerClass {
    name := "ShippingMethodsFactory",
    javaName := "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("defaultShippingMethodInterface", JV.null), ("document", JV.null), ("shippingVector", JV.null)],
    statics := #[("SHIPPINGMETHODSFILEPATHSTRING", JV.null), ("SHIPPINGMETHODSFILENAME", (JV.str "shippingMethods.xml"))],
    methods := #[
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("getDefaultInstance_0", #[], false, m_getDefaultInstance_0), 
        ("jinit_2", #["AbeClientInformationInterface", "StoreFrontInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ShippingMethodsFactory


