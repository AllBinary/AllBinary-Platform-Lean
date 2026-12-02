-- Generated Code Do Not Modify
-- package org.allbinary.business.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getPathLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPath : JV := (JR.arg jargs 0)
    let mut l_count : JV := (JR.asI (<- JR.callStatic "StringUtils" "countMatches_2" #[(<- JR.call l_categoryPath "toString_0" #[]), (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")]))
    return (JR.asI l_count)


def m_getNameFromNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_attributes : JV := (<- JR.call l_node "getAttributes_0" #[])
    let mut l_attrNode : JV := (<- JR.call l_attributes "getNamedItem_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "LABEL")])
    if JR.truth (<- JR.ne l_attrNode JV.null) then
        return (<- JR.call l_attrNode "getValue_0" #[])
    else
        let mut l_labelNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "LABEL"), (<- JR.call l_node "getChildNodes_0" #[])])
        if JR.truth (<- JR.ne l_labelNode JV.null) then
            return (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_labelNode])
        pure ()
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CategoryUtil",
    javaName := "org.allbinary.business.category.CategoryUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getPathLevel_1", #["AbPath"], true, m_getPathLevel_1), 
        ("getNameFromNode_1", #["Node"], true, m_getNameFromNode_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryUtil


