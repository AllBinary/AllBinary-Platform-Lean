-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TagStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "DO_START_TAG" (JV.str "doStartTag")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TagStrings" "instance" (<- JR.new "TagStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TagStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TagStrings",
    javaName := "tags.TagStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("DO_START_TAG", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TagStrings


