-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreCustomizerComponentUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreCustomizerComponentUtil" "instance" (<- JR.new "StoreCustomizerComponentUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreCustomizerComponentUtil" "instance")


def m_generate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Generating Modified Views For: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "generateModifiedViews()")])
        pure ()
    let mut l_customizerUtil : JV := (<- JR.callStatic "CustomizerUtil" "getInstance_0" #[])
    let mut l_allCustomizedViews : JV := (<- JR.call l_customizerUtil "getTransformInfoObjectConfigGroupComponentNodes_1" #[l_transformInfoInterface])
    let mut l_size : JV := (JR.asI (<- JR.call l_allCustomizedViews "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextTransformInfoInterface : JV := (<- JR.call l_allCustomizedViews "get_1" #[l_index])
            let mut l_allViewsToBeModified : JV := (<- JR.call l_customizerUtil "getTransformInfoObjectConfigComponentNodesToCustomize_2" #[l_transformInfoInterface, l_nextTransformInfoInterface])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "View or component that was modified by a Customizer: ") (<- JR.call l_nextTransformInfoInterface "getName_0" #[])), this, (JV.str "generateModifiedViews()")])
                pure ()
            let _ := (<- JR.call this "generate_3" #[l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModified])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_generate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_allViewsToBeModifiedVector : JV := (JR.arg jargs 2)
    let mut l_customizerUtil : JV := (<- JR.callStatic "CustomizerUtil" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_allViewsToBeModifiedVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextTransformInfoInterface : JV := (<- JR.call l_allViewsToBeModifiedVector "get_1" #[l_index])
            let mut l_specifiedTransformInfoInterface : JV := (<- JR.call l_customizerUtil "getTransformInfoInterfaceToCustomize_2" #[l_transformInfoInterface, l_nextTransformInfoInterface])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Retrieved: ") (<- JR.call l_specifiedTransformInfoInterface "getName_0" #[])), this, (JV.str "generateModifiedViews()")])
                pure ()
            let _ := (<- JR.call (<- JR.callStatic "TransformGeneratorUtil" "getInstance_0" #[]) "generate_3" #[l_abeClientInformation, l_nextTransformInfoInterface, l_specifiedTransformInfoInterface])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreCustomizerComponentUtil",
    javaName := "views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("generate_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, m_generate_2), 
        ("generate_3", #["AbeClientInformationInterface", "TransformInfoInterface", "BasicArrayList"], false, m_generate_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreCustomizerComponentUtil


