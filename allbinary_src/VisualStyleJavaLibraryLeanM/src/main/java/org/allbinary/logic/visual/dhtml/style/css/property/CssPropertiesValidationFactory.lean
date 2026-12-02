-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css.property
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssPropertiesValidationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1_NodeList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nodeList : JV := (JR.arg jargs 0)
    let mut l_propertiesVector : JV := (<- JR.new "BasicArrayListD" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_node : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_node "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "CssPropertyData" "getInstance_0" #[]) "NAME")]) (JV.int 0)) then
                let mut l_cssPropertyValidationInterface : JV := (<- JR.callStatic "CssPropertyValidationFactory" "getInstance_1" #[l_node])
                let _ := (<- JR.call l_propertiesVector "add_1" #[l_cssPropertyValidationInterface])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_propertiesVector


def m_getInstance_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_styles : JV := (<- JR.new "BasicArrayListD" #[])
    return l_styles


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CssPropertiesValidationFactory",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["NodeList"], true, m_getInstance_1_NodeList), 
        ("getInstance_1", #["HashMap"], true, m_getInstance_1_HashMap), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssPropertiesValidationFactory


