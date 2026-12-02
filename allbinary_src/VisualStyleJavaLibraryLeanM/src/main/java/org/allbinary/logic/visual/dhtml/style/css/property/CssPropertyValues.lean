-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css.property
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssPropertyValues

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_cssPropertyValueData : JV := (<- JR.callStatic "CssPropertyValueData" "getInstance_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "propertyValueVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_value : JV := (<- JR.call (<- JR.getField this "propertyValueVector") "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_cssPropertyValueData "NAME")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "BRACKET_OPEN")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "BRACKET_CLOSE")])
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call l_stringBuffer "toString_0" #[]), l_value])
            l_index := (JR.inc l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "CssPropertyValues HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toXmlNode()")])
        pure ()
    return (<- JR.callStatic "ModDomHelper" "createNameValueIndexNodes_4" #[l_document, (<- JR.getField (<- JR.callStatic "CssPropertyData" "getInstance_0" #[]) "VALUES"), (<- JR.getField (<- JR.callStatic "CssPropertyValueData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "propertyValueVector")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "propertyValueVector" (<- JR.new "BasicArrayListD" #[])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_indexPropertyValueHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setField this "propertyValueVector" (<- JR.new "BasicArrayListD" #[])
    let mut l_cssPropertyNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "CssPropertyValueData" "getInstance_0" #[]) "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STYLE")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Properties: ") (<- JR.call l_cssPropertyNodeVector "size_0" #[])), this, (JV.str "CssProperties()")])
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.call l_cssPropertyNodeVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_cssPropertyValueNode : JV := (<- JR.call l_cssPropertyNodeVector "get_1" #[l_index])
            let mut l_valueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_cssPropertyValueNode "getChildNodes_0" #[])])
            let mut l_propertyValue : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_valueNode])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "STYLE")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Property Value: ") l_propertyValue), this, (JV.str "CssProperties()")])
                pure ()
            let mut l_indexNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "INDEX"), (<- JR.call l_cssPropertyValueNode "getChildNodes_0" #[])])
            let mut l_indexValue : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_indexNode])
            let _ := (<- JR.call l_indexPropertyValueHashMap "put_2" #[l_indexValue, l_propertyValue])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size2 : JV := (JR.asI (<- JR.call (<- JR.call l_indexPropertyValueHashMap "keySet_0" #[]) "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let mut l_indexInt : JV := (<- JR.new "Integer" #[l_index])
            let mut l_propertyValue : JV := (<- JR.call l_indexPropertyValueHashMap "get_1" #[(<- JR.call l_indexInt "toString_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "propertyValueVector") "add_1" #[l_propertyValue])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "CssPropertyValues",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("propertyValueVector", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssPropertyValues


