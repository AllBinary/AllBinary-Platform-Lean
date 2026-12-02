-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ModDomHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createTextNode_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_text : JV := (JR.arg jargs 2)
    let mut l_newValueNode : JV := (<- JR.call l_document "createElement_1" #[l_name])
    let mut l_newValueTextNode : JV := (<- JR.call l_document "createTextNode_1" #[l_text])
    let _ := (<- JR.call l_newValueNode "appendChild_1" #[l_newValueTextNode])
    return l_newValueNode


def m_createValueNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_text : JV := (JR.arg jargs 1)
    return (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "DomData" "VALUE"), l_text])


def m_createNameNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_text : JV := (JR.arg jargs 1)
    return (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "DomData" "NAME"), l_text])


def m_createIndexNode_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "DomData" "INDEX"), (<- JR.call (<- JR.new "Integer" #[l_index]) "toString_0" #[])])


def m_createNameValueNodes_4_Document_String_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_elementName : JV := (JR.arg jargs 1)
    let mut l_nameText : JV := (JR.arg jargs 2)
    let mut l_valueText : JV := (JR.arg jargs 3)
    let mut l_newNode : JV := (<- JR.call l_document "createElement_1" #[l_elementName])
    let _ := (<- JR.call l_newNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameNode_2" #[l_document, l_nameText])])
    let _ := (<- JR.call l_newNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createValueNode_2" #[l_document, l_valueText])])
    return l_newNode


def m_createNameValueNodes_3_Document_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_elementNameAndNameText : JV := (JR.arg jargs 1)
    let mut l_valueText : JV := (JR.arg jargs 2)
    let mut l_newNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_4" #[l_document, l_elementNameAndNameText, l_elementNameAndNameText, l_valueText])
    return l_newNode


def m_createNameValueIndexNodes_4_Document_String_int_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_elementNameAndNameText : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let mut l_valueText : JV := (JR.arg jargs 3)
    let mut l_newNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_elementNameAndNameText, l_valueText])
    let _ := (<- JR.call l_newNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createIndexNode_2" #[l_document, l_index])])
    return l_newNode


def m_createNameValueNodes_3_Document_String_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_rootNode : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[l_rootNode])
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_node, l_hashMap])


def m_createNameValueNodes_3_Document_Node_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_objectKey : JV := (<- JR.aget l_keyArray l_i)
            let mut l_name : JV := l_objectKey
            let mut l_anyType : JV := (<- JR.call l_hashMap "get_1" #[l_objectKey])
            if JR.truth (<- JR.eq l_anyType JV.null) then
                let mut l_value : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
                let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
                pure ()
            else
                if JR.truth (<- JR.instanceOf l_anyType "String") then
                    let mut l_value : JV := (<- JR.call l_stringUtil "getNonNull_1" #[l_anyType])
                    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
                    pure ()
                else
                    if JR.truth (<- JR.instanceOf l_anyType "HashMap") then
                        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_hashMap])])
                        pure ()
                    else
                        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "HashMap value is the wrong instance and is: ") (<- JR.callStatic "ClassUtil" "viewAll_2" #[l_anyType, (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")]))])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def m_createNameValueNodes_4_Document_String_String_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_rootNodeName : JV := (JR.arg jargs 1)
    let mut l_duplicateNodeName : JV := (JR.arg jargs 2)
    let mut l_valueVector : JV := (JR.arg jargs 3)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[l_rootNodeName])
    let mut l_size : JV := (JR.asI (<- JR.call l_valueVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_value : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_valueVector "get_1" #[l_i])])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_duplicateNodeName, l_value])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def m_createNameValueIndexNodes_4_Document_String_String_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_rootNodeName : JV := (JR.arg jargs 1)
    let mut l_duplicateNodeName : JV := (JR.arg jargs 2)
    let mut l_valueVector : JV := (JR.arg jargs 3)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[l_rootNodeName])
    let mut l_size : JV := (JR.asI (<- JR.call l_valueVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_value : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_valueVector "get_1" #[l_index])])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueIndexNodes_4" #[l_document, l_duplicateNodeName, l_index, l_value])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_createNodeWithValueNodes_3_Document_String_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_rootNode : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[l_rootNode])
    return (<- JR.callStatic "ModDomHelper" "createNodeWithValueNodes_3" #[l_document, l_node, l_hashMap])


def m_createNodeWithValueNodes_3_Document_Node_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (JR.arg jargs 2)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_name : JV := (<- JR.aget l_keyArray l_i)
            let mut l_anyType : JV := (<- JR.call l_hashMap "get_1" #[l_name])
            let mut l_value : JV := (<- JR.call l_stringUtil "getNonNull_1" #[l_anyType])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, l_name, l_value])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ModDomHelper",
    javaName := "org.allbinary.data.tree.dom.ModDomHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("createTextNode_3", #["Document", "String", "String"], true, m_createTextNode_3), 
        ("createValueNode_2", #["Document", "String"], true, m_createValueNode_2), 
        ("createNameNode_2", #["Document", "String"], true, m_createNameNode_2), 
        ("createIndexNode_2", #["Document", "int"], true, m_createIndexNode_2), 
        ("createNameValueNodes_4", #["Document", "String", "String", "String"], true, m_createNameValueNodes_4_Document_String_String_String), 
        ("createNameValueNodes_3", #["Document", "String", "String"], true, m_createNameValueNodes_3_Document_String_String), 
        ("createNameValueIndexNodes_4", #["Document", "String", "int", "String"], true, m_createNameValueIndexNodes_4_Document_String_int_String), 
        ("createNameValueNodes_3", #["Document", "String", "HashMap"], true, m_createNameValueNodes_3_Document_String_HashMap), 
        ("createNameValueNodes_3", #["Document", "Node", "HashMap"], true, m_createNameValueNodes_3_Document_Node_HashMap), 
        ("createNameValueNodes_4", #["Document", "String", "String", "BasicArrayList"], true, m_createNameValueNodes_4_Document_String_String_BasicArrayList), 
        ("createNameValueIndexNodes_4", #["Document", "String", "String", "BasicArrayList"], true, m_createNameValueIndexNodes_4_Document_String_String_BasicArrayList), 
        ("createNodeWithValueNodes_3", #["Document", "String", "HashMap"], true, m_createNodeWithValueNodes_3_Document_String_HashMap), 
        ("createNodeWithValueNodes_3", #["Document", "Node", "HashMap"], true, m_createNodeWithValueNodes_3_Document_Node_HashMap), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ModDomHelper


