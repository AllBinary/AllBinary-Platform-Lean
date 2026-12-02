-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomTagSupport

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "tagStrings" (<- JR.callStatic "TagStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomTagSupport",
    javaName := "tags.CustomTagSupport",
    super := "TagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("tagStrings", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomTagSupport


