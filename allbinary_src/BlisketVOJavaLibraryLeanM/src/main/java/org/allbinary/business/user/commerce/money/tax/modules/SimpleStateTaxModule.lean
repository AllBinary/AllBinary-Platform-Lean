-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.tax.modules
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SimpleStateTaxModule

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "ALL" (<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "STAR")
    JR.setField this "STATETAXPATH" (JV.str "/generic/taxes/")
    JR.setField this "STATETAXFILE" (JV.str "stateTaxation.xml")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTaxRate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_streetAddress : JV := (JR.arg jargs 0)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 1)
    JR.setField this "streetAddress" l_streetAddress
    JR.setField this "storeFrontInterface" l_storeFrontInterface
    let mut l_fileAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")) (<- JR.call (<- JR.getField this "storeFrontInterface") "getName_0" #[])) (<- JR.getField this "STATETAXPATH")), (<- JR.getField this "STATETAXFILE")])
    let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[l_fileAbPath])
    JR.setField this "document" (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAX")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Tax Doc: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.getField this "document")])), this, (JV.str "getTaxRate")])
        pure ()
    let mut l_state : JV := (<- JR.call (<- JR.getField this "streetAddress") "getState_0" #[])
    let mut l_country : JV := (<- JR.call (<- JR.getField this "streetAddress") "getCountry_0" #[])
    l_state := (<- JR.call l_state "toUpperCase_0" #[])
    let mut l_nodeList : JV := (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getStatic "TaxData" "NAME")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            let mut l_taxNodeChildren : JV := (<- JR.call l_node "getChildNodes_0" #[])
            let mut l_streetAddressNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "NAME"), l_taxNodeChildren])
            let mut l_taxableStreetAddress : JV := (<- JR.new "StreetAddress" #[l_streetAddressNode])
            let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
            if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_country])) (do pure (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_taxableStreetAddress "getCountry_0" #[])])))) (do pure (<- JR.eq (<- JR.call l_country "compareTo_1" #[(<- JR.call l_taxableStreetAddress "getCountry_0" #[])]) (JV.int 0)))) then
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_state JV.null) (do pure (<- JR.ne (<- JR.call l_taxableStreetAddress "getState_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call l_state "compareTo_1" #[(<- JR.call l_taxableStreetAddress "getState_0" #[])]) (JV.int 0)))) then
                    let mut l_rateNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "TaxData" "RATE"), l_taxNodeChildren])
                    let mut l_taxRate : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_rateNode])
                    let mut l_taxRateFloat : JV := (<- JR.new "Float" #[(<- JR.mul (JR.toD (<- JR.call (<- JR.new "Float" #[l_taxRate]) "floatValue_0" #[])) (JV.double 0.01))])
                    return l_taxRateFloat
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.new "Float" #[(JV.int 0)])


def m_isValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_streetAddress : JV := (JR.arg jargs 0)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 1)
    try
        JR.setField this "streetAddress" l_streetAddress
        JR.setField this "storeFrontInterface" l_storeFrontInterface
        let mut l_fileAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")) (<- JR.call (<- JR.getField this "storeFrontInterface") "getName_0" #[])) (<- JR.getField this "STATETAXPATH")), (<- JR.getField this "STATETAXFILE")])
        let mut l_data : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[l_fileAbPath])
        JR.setField this "document" (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_data])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAX")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Tax Doc: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.getField this "document")])), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID")])
            pure ()
        let mut l_country : JV := (<- JR.call (<- JR.getField this "streetAddress") "getCountry_0" #[])
        let mut l_rootNode : JV := (<- JR.call (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "NAME")]) "item_1" #[(JV.int 0)])
        let mut l_nodeList : JV := (<- JR.call (<- JR.getField this "document") "getElementsByTagName_1" #[(<- JR.getStatic "TaxData" "NAME")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
                let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
                let mut l_taxNodeChildren : JV := (<- JR.call l_node "getChildNodes_0" #[])
                let mut l_streetAddressNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "NAME"), l_taxNodeChildren])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAX")]) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "StreetAddress Node: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_streetAddressNode "getNodeName_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Value: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_streetAddressNode "getNodeValue_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Number Of Children: ")])
                    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(JR.toI (<- JR.call (<- JR.call l_streetAddressNode "getChildNodes_0" #[]) "getLength_0" #[]))])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID")])
                    pure ()
                let mut l_taxableStreetAddress : JV := (<- JR.new "StreetAddress" #[l_streetAddressNode])
                let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
                if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_country])) (do pure (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_taxableStreetAddress "getCountry_0" #[])])))) (do pure (<- JR.eq (<- JR.call (<- JR.call l_taxableStreetAddress "getCountry_0" #[]) "compareTo_1" #[(<- JR.getField this "ALL")]) (JV.int 0)))) then
                    return (JV.bool true)
                if JR.truth (<- JR.cand (<- JR.cand (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_country])) (do pure (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_taxableStreetAddress "getCountry_0" #[])])))) (do pure (<- JR.eq (<- JR.call l_country "compareTo_1" #[(<- JR.call l_taxableStreetAddress "getCountry_0" #[])]) (JV.int 0)))) then
                    let mut l_state : JV := (<- JR.call (<- JR.getField this "streetAddress") "getState_0" #[])
                    if JR.truth (<- JR.ne l_state JV.null) then
                        return (JV.bool true)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (JV.bool false)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SimpleStateTaxModule",
    javaName := "org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule",
    super := "Object",
    interfaces := #["TaxModuleInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("streetAddress", JV.null), ("storeFrontInterface", JV.null), ("ALL", JV.null), ("STATETAXPATH", JV.null), ("STATETAXFILE", JV.null), ("document", JV.null)],
    statics := #[],
    methods := #[
        ("getTaxRate_2", #["StreetAddress", "StoreFrontInterface"], false, m_getTaxRate_2), 
        ("isValid_2", #["StreetAddress", "StoreFrontInterface"], false, m_isValid_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SimpleStateTaxModule


