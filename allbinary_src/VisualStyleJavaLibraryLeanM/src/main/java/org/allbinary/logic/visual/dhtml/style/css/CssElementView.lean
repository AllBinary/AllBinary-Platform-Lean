-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssElementView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "TITLE" (JV.str "title")
    JR.setField this "DESCRIPTION" (JV.str "description")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "value")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.getField this "value")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField this "TITLE"), (<- JR.getField this "title")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField this "DESCRIPTION"), (<- JR.getField this "description")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "CssView HashMap: ") (<- JR.call l_hashMap "toString_0" #[])), this, (JV.str "toXmlNode")])
        pure ()
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "CssElementData" "getInstance_0" #[]) "NAME"), l_hashMap])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "cssPropertyVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_cssPropertyDomNodeInterface : JV := (<- JR.call (<- JR.getField this "cssPropertyVector") "get_1" #[l_index])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_cssPropertyDomNodeInterface "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_size2 : JV := (JR.asI (<- JR.call (<- JR.getField this "cssElementVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let mut l_cssElementDomNodeInterface : JV := (<- JR.call (<- JR.getField this "cssElementVector") "get_1" #[l_index])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_cssElementDomNodeInterface "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "cssPropertyVector" (<- JR.new "BasicArrayListD" #[])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "title" (<- JR.getField l_stringUtil "EMPTY_STRING")
    JR.setField this "description" (<- JR.getField l_stringUtil "EMPTY_STRING")
    JR.setField this "value" (<- JR.getField l_stringUtil "EMPTY_STRING")
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        let mut l_valueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_node "getChildNodes_0" #[])])
        JR.setField this "value" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_valueNode])
        let mut l_titleValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField this "TITLE"), (<- JR.call l_node "getChildNodes_0" #[])])
        if JR.truth (<- JR.ne l_titleValueNode JV.null) then
            JR.setField this "title" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_titleValueNode])
            pure ()
        else
            let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
            JR.setField this "title" (<- JR.getField l_stringUtil "EMPTY_STRING")
            pure ()
        let mut l_descriptionValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField this "DESCRIPTION"), (<- JR.call l_node "getChildNodes_0" #[])])
        if JR.truth (<- JR.ne l_descriptionValueNode JV.null) then
            JR.setField this "description" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_descriptionValueNode])
            pure ()
        else
            JR.setField this "description" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Value: ")]) "append_1" #[(<- JR.getField this "value")]) "append_1" #[(JV.str "\nTitle: ")]) "append_1" #[(<- JR.getField this "title")]) "append_1" #[(JV.str "\nDescription: ")]) "append_1" #[(<- JR.getField this "description")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
            pure ()
        let mut l_cssElementStyleNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "CssElementData" "getInstance_0" #[]) "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Child Css Elements: ") (<- JR.call l_cssElementStyleNodeVector "size_0" #[])), this, (JV.str "CssElementView()")])
            pure ()
        JR.setField this "cssElementVector" (<- JR.callStatic "CssElementsValidationFactory" "getInstance_1" #[l_cssElementStyleNodeVector])
        let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
        JR.setField this "cssPropertyVector" (<- JR.callStatic "CssPropertiesValidationFactory" "getInstance_1" #[l_nodeList])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Value: ")]) "append_1" #[(<- JR.getField this "value")]) "append_1" #[(JV.str "\nTitle: ")]) "append_1" #[(<- JR.getField this "title")]) "append_1" #[(JV.str "\nDescription: ")]) "append_1" #[(<- JR.getField this "description")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[(JV.str "CssElementView")])
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "CssElementView",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.CssElementView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("TITLE", JV.null), ("DESCRIPTION", JV.null), ("value", JV.null), ("title", JV.null), ("description", JV.null), ("cssElementVector", JV.null), ("cssPropertyVector", JV.null)],
    statics := #[],
    methods := #[
        ("getValue_0", #[], false, m_getValue_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssElementView


