-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NameSpaceRequestParamData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NameSpaceRequestParamData",
    javaName := "org.allbinary.logic.communication.http.request.NameSpaceRequestParamData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "NAMESPACE_REQUESTDATA_NAME")), ("VALUE", (JV.str "INPUT_VALUE")), ("PROPERTIES", (JV.str "_PROPERTIES_")), ("SEP", (JV.str "_DOT_")), ("PROPERTIESSEPARATOR", (JV.str "_PROPDOT_")), ("DOCUMENT", (JV.str "NAMESPACE_REQUESTDATA_DOCUMENT"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NameSpaceRequestParamData


