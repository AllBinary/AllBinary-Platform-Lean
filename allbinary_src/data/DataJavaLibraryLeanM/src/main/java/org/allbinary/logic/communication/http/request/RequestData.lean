-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RequestData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RequestData",
    javaName := "org.allbinary.logic.communication.http.request.RequestData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("REQUEST", (JV.str "REQUESTDATA_REQUEST")), ("PARAMETER", (JV.str "REQUESTDATA_PARAMETER")), ("VIEWS", (JV.str "REQUESTDATA_VIEWS")), ("VISITORS", (JV.str "REQUESTDATA_VISITORS"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RequestData


