-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CssElementsValidationFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cssElementStyleNodeList : JV := (JR.arg jargs 0)
    let mut l_styles : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_cssElementStyleNodeList "size_0" #[]))
    let mut l_cssElementStyleNode : JV := JV.null
    let mut l_cssValidationInterface : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_cssElementStyleNode := (<- JR.call l_cssElementStyleNodeList "get_1" #[l_index])
            l_cssValidationInterface := (<- JR.callStatic "CssElementValidationFactory" "getInstance_1" #[l_cssElementStyleNode])
            let _ := (<- JR.call l_styles "add_1" #[l_cssValidationInterface])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_styles


def m_getInstance_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_styles : JV := (<- JR.new "BasicArrayListD" #[])
    return l_styles


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CssElementsValidationFactory",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["BasicArrayList"], true, m_getInstance_1_BasicArrayList), 
        ("getInstance_1", #["HashMap"], true, m_getInstance_1_HashMap), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CssElementsValidationFactory


