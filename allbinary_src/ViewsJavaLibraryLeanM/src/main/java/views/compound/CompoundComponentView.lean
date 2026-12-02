-- Generated Code Do Not Modify
-- package views.compound
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CompoundComponentView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CompoundComponentView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.callInherited this "CompoundComponentView" "getDoc_0" #[])])
        let mut l_result : JV := (<- JR.call (<- JR.new "CompoundTransform" #[(<- JR.callInherited this "CompoundComponentView" "getTransformInfoInterface_0" #[])]) "translate_1" #[l_success])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CompoundComponentView") "put_4" #[(<- JR.getField (<- JR.getInherited this "CompoundComponentView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CompoundComponentView",
    javaName := "views.compound.CompoundComponentView",
    super := "HttpStoreComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_CompoundComponentView", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CompoundComponentView


