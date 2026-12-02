-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StylesValidationFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StylesValidationFactory" "instance" (<- JR.new "StylesValidationFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StylesValidationFactory" "instance")


def m_getInstance_1_Document (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_nodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "StylesData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Style Present: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Styles Present: ") (<- JR.call l_nodeList "getLength_0" #[])), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_stylesNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            let mut l_styleNodeList : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "StyleData" "getInstance_0" #[]) "NAME"), (<- JR.call l_stylesNode "getChildNodes_0" #[])])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Style Nodes Present: ") (<- JR.call l_styleNodeList "size_0" #[])), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
                pure ()
            if true then
                let mut l_styleNodesIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_styleNodesIndex (<- JR.call l_styleNodeList "size_0" #[]))) then break
                    let mut l_styleNode : JV := (<- JR.call l_styleNodeList "get_1" #[l_styleNodesIndex])
                    let mut l_cssElementStyleNodeList : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "CssElementData" "getInstance_0" #[]) "NAME"), (<- JR.call l_styleNode "getChildNodes_0" #[])])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Element Nodes Present: ") (<- JR.call l_cssElementStyleNodeList "size_0" #[])), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
                        pure ()
                    return (<- JR.callStatic "CssElementsValidationFactory" "getInstance_1" #[l_cssElementStyleNodeList])
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "No Style Present"), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
        pure ()
    return (<- JR.new "BasicArrayListD" #[])


def m_getInstance_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_stylesDocument : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "NameSpaceRequestParamData" "DOCUMENT")])
    return (<- JR.call (<- JR.callStatic "StylesValidationFactory" "getInstance_0" #[]) "getInstance_1" #[l_stylesDocument])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StylesValidationFactory",
    javaName := "org.allbinary.logic.visual.dhtml.style.StylesValidationFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["Document"], false, m_getInstance_1_Document), 
        ("getInstance_1", #["HashMap"], true, m_getInstance_1_HashMap), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StylesValidationFactory


