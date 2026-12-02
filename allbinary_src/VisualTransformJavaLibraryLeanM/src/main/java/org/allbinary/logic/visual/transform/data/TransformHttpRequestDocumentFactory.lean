-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.data
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformHttpRequestDocumentFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_weblisketSession : JV := (JR.arg jargs 1)
    return (<- JR.new "TransformHttpRequestDocument" #[l_pageContext, l_weblisketSession])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformHttpRequestDocumentFactory",
    javaName := "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_2", #["PageContext", "WeblisketSession"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformHttpRequestDocumentFactory


