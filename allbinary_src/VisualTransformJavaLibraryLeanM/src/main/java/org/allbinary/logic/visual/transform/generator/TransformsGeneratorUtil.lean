-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformsGeneratorUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformsGeneratorUtil" "instance" (<- JR.new "TransformsGeneratorUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformsGeneratorUtil" "instance")


def m_generateComponentsFromObjectConfig_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_group : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Started Group: ") l_group), this, (JV.str "generateComponentsFromObjectConfig(2)")])
        pure ()
    let mut l_transformInfoObjectConfigInterface : JV := (<- JR.call l_transformInfoInterface "getObjectConfigInterface_0" #[])
    let mut l_result : JV := (<- JR.call this "generateComponentsFromObjectConfig_4" #[l_abeClientInformation, l_transformInfoObjectConfigInterface, l_transformInfoInterface, l_group])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "End Group: ") l_group), this, (JV.str "generateComponentsFromObjectConfig(2)")])
        pure ()
    return l_result


def m_generateComponentsFromObjectConfig_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoObjectConfigInterface : JV := (JR.arg jargs 1)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 2)
    let mut l_group : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Started Group: ") l_group), this, (JV.str "generateComponentsFromObjectConfig()")])
        pure ()
    let mut l_transformInfoObjectConfigComponentVector : JV := (<- JR.call l_transformInfoObjectConfigInterface "getTransformsGroup_1" #[l_group])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Processing ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_transformInfoObjectConfigComponentVector "size_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Components Group: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_group])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "generateComponentsFromObjectConfig()")])
        pure ()
    if JR.truth (<- JR.lt (<- JR.call l_transformInfoObjectConfigComponentVector "size_0" #[]) (JV.int 1)) then
        throw (<- JR.new "Exception" #[(JV.str "No Pages Generated For Template.")])
    let mut l_size : JV := (JR.asI (<- JR.call l_transformInfoObjectConfigComponentVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_transformInfoObjectConfigComponent : JV := (<- JR.call l_transformInfoObjectConfigComponentVector "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.callStatic "TransformGeneratorUtil" "getInstance_0" #[]) "generate_3" #[l_abeClientInformation, l_transformInfoObjectConfigComponent, l_transformInfoInterface])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Done Group: ") l_group), this, (JV.str "generateComponentsFromObjectConfig()")])
        pure ()
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<!-- Generated all template views successfully for View: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_transformInfoInterface "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "-->")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformsGeneratorUtil",
    javaName := "org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("generateComponentsFromObjectConfig_3", #["AbeClientInformationInterface", "TransformInfoInterface", "String"], false, m_generateComponentsFromObjectConfig_3), 
        ("generateComponentsFromObjectConfig_4", #["AbeClientInformationInterface", "TransformInfoObjectConfigInterface", "TransformInfoInterface", "String"], false, m_generateComponentsFromObjectConfig_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformsGeneratorUtil


