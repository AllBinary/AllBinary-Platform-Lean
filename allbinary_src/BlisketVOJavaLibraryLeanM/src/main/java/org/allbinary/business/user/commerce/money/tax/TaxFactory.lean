-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.tax
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TaxFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "TAXATIONFILENAME" (JV.str "taxationMethod.xml")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TaxFactory" "instance" (<- JR.new "TaxFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TaxFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_storeFrontInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "generic")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "taxes")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let mut l_abPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField this "TAXATIONFILENAME")])
    let mut l_transformInfoObjectConfigData : JV := (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[])
    let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField l_transformInfoObjectConfigData "UNCRYPTED_EXTENSION"), (<- JR.getField l_transformInfoObjectConfigData "ENCRYPTED_EXTENSION")]) "get_1" #[l_abPath])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])
    let mut l_taxNameNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getStatic "TaxData" "NAME")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_taxNameNodeList "getLength_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_taxNameNodeList "item_1" #[l_index])
            let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
            if JR.truth (<- JR.ne l_nodeList JV.null) then
                let mut l_classNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DynamicObjectData" "NAME"), l_nodeList])
                if JR.truth (<- JR.ne l_classNameNode JV.null) then
                    let mut l_className : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_classNameNode])
                    return (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_className])
                else
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAX")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Class Node Null"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
                        pure ()
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAX")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Tax Name Node Node Children"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.new "SimpleStateTaxModule" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TaxFactory",
    javaName := "org.allbinary.business.user.commerce.money.tax.TaxFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("TAXATIONFILENAME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["AbeClientInformationInterface", "StoreFrontInterface"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TaxFactory


