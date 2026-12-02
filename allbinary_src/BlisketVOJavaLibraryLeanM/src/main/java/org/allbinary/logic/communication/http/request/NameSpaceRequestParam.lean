-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NameSpaceRequestParam

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPackages_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "NameSpace: ") (<- JR.call (<- JR.getField this "nameSpaceVector") "toString_0" #[])), this, (JV.str "getPackages()")])
        pure ()
    return (<- JR.getField this "nameSpaceVector")


def m_getPackageProperties_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_packageIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_packagePropertiesHashMap : JV := (<- JR.call (<- JR.getField this "nameSpacePropertiesHashMap") "get_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_packageIndex])])
    if JR.truth (<- JR.eq l_packagePropertiesHashMap JV.null) then
        l_packagePropertiesHashMap := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Package Properties: ") (<- JR.call l_packagePropertiesHashMap "toString_0" #[])), this, (JV.str "getPackagesProperties()")])
        pure ()
    return l_packagePropertiesHashMap


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "\nValue: ") (<- JR.getField this "value")), this, (JV.str "getValue()")])
        pure ()
    return (<- JR.getField this "value")


def m_generatePackagePropertiesHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_properties : JV := (JR.arg jargs 0)
    let mut l_propertiesTokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getStatic "NameSpaceRequestParamData" "PROPERTIESSEPARATOR")])
    let mut l_packagePropertiesHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_propertyVector : JV := (<- JR.call l_propertiesTokenizer "getTokensFromString_2" #[l_properties, (<- JR.new "BasicArrayListD" #[])])
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_propertyTokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField (<- JR.callStatic "HtmlNameMathData" "getInstance_0" #[]) "EQUALS")])
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.call l_propertyVector "size_0" #[]))
    repeat
        if !(JR.truth (<- JR.lt l_index l_size)) then break
        let mut l_property : JV := (<- JR.call l_propertyVector "get_1" #[l_index])
        let _ := (<- JR.call l_list "clear_0" #[])
        let mut l_propertyNameValueVector : JV := (<- JR.call l_propertyTokenizer "getTokensFromString_2" #[l_property, l_list])
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 (<- JR.call l_propertyNameValueVector "size_0" #[]))) then break
            let jtemp12 : JV := l_index2
            l_index2 := (JR.inc jtemp12)
            let mut l_propertyName : JV := (<- JR.call l_propertyNameValueVector "get_1" #[jtemp12])
            if JR.truth (<- JR.gt (<- JR.call l_propertyNameValueVector "size_0" #[]) (JV.int 1)) then
                let jtemp14 : JV := l_index2
                l_index2 := (JR.inc jtemp14)
                let mut l_propertyValue : JV := (<- JR.call l_propertyNameValueVector "get_1" #[jtemp14])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "\nProperty Name: ") l_propertyName) (JV.str "\nProperty Value: ")) l_propertyValue), this, (JV.str "generatePackagePropertiesHashMap()")])
                    pure ()
                let _ := (<- JR.call l_packagePropertiesHashMap "put_2" #[l_propertyName, l_propertyValue])
                pure ()
            else
                let _ := (<- JR.call l_packagePropertiesHashMap "put_2" #[l_propertyName, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
                pure ()
            pure ()
        pure ()
    return l_packagePropertiesHashMap


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nameSpace : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "nameSpaceVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "nameSpacePropertiesHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setField this "value" l_value
    let mut l_beginIndex : JV := (JR.asI (<- JR.call l_nameSpace "indexOf_1" #[(<- JR.getStatic "NameSpaceRequestParamData" "NAME")]))
    if JR.truth (<- JR.lt l_beginIndex (JV.int 0)) then
        throw (<- JR.new "Exception" #[(JV.str "Not a NameSpaceRequest")])
    let mut l_packages : JV := (<- JR.call l_nameSpace "substring_1" #[(<- JR.add (<- JR.add l_beginIndex (<- JR.call (<- JR.getStatic "NameSpaceRequestParamData" "NAME") "length_0" #[])) (<- JR.call (<- JR.getStatic "NameSpaceRequestParamData" "SEP") "length_0" #[]))])
    let mut l_sepTokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getStatic "NameSpaceRequestParamData" "SEP")])
    let mut l_nameSpaceWithPropertiesVector : JV := (<- JR.call l_sepTokenizer "getTokensFromString_2" #[l_packages, (<- JR.new "BasicArrayListD" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "\nSep Tokens: ") (<- JR.call l_nameSpaceWithPropertiesVector "toString_0" #[])), this, (JV.str "NameSpaceRequestParam()")])
        pure ()
    let mut l_nameSpaceAndPropertiesTokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getStatic "NameSpaceRequestParamData" "PROPERTIES")])
    let mut l_packageIndex : JV := (JR.asI (JV.int 0))
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_index : JV := (JR.asI (JV.int 0))
    let mut l_size : JV := (JR.asI (<- JR.call l_nameSpaceWithPropertiesVector "size_0" #[]))
    repeat
        if !(JR.truth (<- JR.lt l_index l_size)) then break
        let jtemp3 : JV := l_index
        l_index := (JR.inc jtemp3)
        let mut l_nameSpaceWithProperties : JV := (<- JR.call l_nameSpaceWithPropertiesVector "get_1" #[jtemp3])
        let _ := (<- JR.call l_list "clear_0" #[])
        let mut l_nameSpaceAndPropertiesVector : JV := (<- JR.call l_nameSpaceAndPropertiesTokenizer "getTokensFromString_2" #[l_nameSpaceWithProperties, l_list])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "\nPackageName and PackageName Properties Tokens: ") (<- JR.call l_nameSpaceAndPropertiesVector "toString_0" #[])), this, (JV.str "NameSpaceRequestParam()")])
            pure ()
        if JR.truth (<- JR.gt (<- JR.call l_nameSpaceAndPropertiesVector "size_0" #[]) (JV.int 0)) then
            let mut l_packageName : JV := (<- JR.call l_nameSpaceAndPropertiesVector "get_1" #[(JV.int 0)])
            if JR.truth (<- JR.eq l_packageName JV.null) then
                throw (<- JR.new "Exception" #[(JV.str "Package Name Is Null")])
            let _ := (<- JR.call (<- JR.getField this "nameSpaceVector") "add_1" #[l_packageName])
            if JR.truth (<- JR.gt (<- JR.call l_nameSpaceAndPropertiesVector "size_0" #[]) (JV.int 1)) then
                let mut l_properties : JV := (<- JR.call l_nameSpaceAndPropertiesVector "get_1" #[(JV.int 1)])
                let mut l_packagePropertiesHashMap : JV := (<- JR.call this "generatePackagePropertiesHashMap_1" #[l_properties])
                let _ := (<- JR.call (<- JR.getField this "nameSpacePropertiesHashMap") "put_2" #[(<- JR.callStatic "Integer" "toString_1" #[l_packageIndex]), l_packagePropertiesHashMap])
                pure ()
            l_packageIndex := (JR.inc l_packageIndex)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "NameSpace: ") (<- JR.call (<- JR.getField this "nameSpaceVector") "toString_0" #[])), this, (JV.str "NameSpaceRequestParam()")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "NameSpaceRequestParam",
    javaName := "org.allbinary.logic.communication.http.request.NameSpaceRequestParam",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("nameSpaceVector", JV.null), ("nameSpacePropertiesHashMap", JV.null), ("value", JV.null)],
    statics := #[],
    methods := #[
        ("getPackages_0", #[], false, m_getPackages_0), 
        ("getPackageProperties_1", #["int"], false, m_getPackageProperties_1), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("generatePackagePropertiesHashMap_1", #["String"], false, m_generatePackagePropertiesHashMap_1), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NameSpaceRequestParam


