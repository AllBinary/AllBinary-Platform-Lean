-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_URIResolverStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "IMPORT_URL" (JV.str "/{import url}")
    JR.setField this "ATTEMPT" (JV.str "attempt to use xsl:import: href=")
    JR.setField this "BASE" (JV.str "\nBase= ")
    JR.setField this "NEW_PATH" (JV.str "\nNew path= ")
    JR.setField this "NOTE" (JV.str "\nNote: ")
    JR.setField this "URL_GLOBAL" (JV.str " is a urlglobal")
    JR.setField this "REQUIRED_EXTENSION" (JV.str "\nRequired Extension: ")
    JR.setField this "RESOLVE" (JV.str "resolve")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "URIResolverStrings" "instance" (<- JR.new "URIResolverStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "URIResolverStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "URIResolverStrings",
    javaName := "org.allbinary.data.tree.dom.URIResolverStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("IMPORT_URL", JV.null), ("ATTEMPT", JV.null), ("BASE", JV.null), ("NEW_PATH", JV.null), ("NOTE", JV.null), ("URL_GLOBAL", JV.null), ("REQUIRED_EXTENSION", JV.null), ("RESOLVE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_URIResolverStrings


