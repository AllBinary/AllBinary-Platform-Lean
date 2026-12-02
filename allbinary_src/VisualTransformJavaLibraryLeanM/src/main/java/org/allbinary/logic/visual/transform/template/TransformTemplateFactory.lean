-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformTemplateFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformTemplateFactory" "instance" (<- JR.new "TransformTemplateFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformTemplateFactory" "instance")


def m_getInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_templateName : JV := (JR.arg jargs 1)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 2)
    let mut l_pageContext : JV := (JR.arg jargs 3)
    try
        let mut l_transformInfoEntity : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
        let mut l_transformInfoInterface : JV := (<- JR.call l_transformInfoEntity "get_3" #[l_templateName, l_propertiesHashMap, l_pageContext])
        return (<- JR.call (<- JR.callStatic "TransformInfoObjectFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_transformInfoInterface])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed To Get Instance")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.concat l_error l_templateName) (JV.str "->TemplateFactory")), this, (JV.str "getInstance(viewName, HashMap, PageContext)"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformTemplateFactory",
    javaName := "org.allbinary.logic.visual.transform.template.TransformTemplateFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_4", #["AbeClientInformationInterface", "String", "HashMap", "PageContext"], false, m_getInstance_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformTemplateFactory


