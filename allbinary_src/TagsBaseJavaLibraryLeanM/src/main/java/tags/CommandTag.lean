-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CommandTag

def jfields (this : JV) : JM JV := do
    JR.setField this "tagStrings_CommandTag" (<- JR.callStatic "TagStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setCommand_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    JR.setField this "command" l_command
    pure JV.null


def m_getCommand_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "command")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CommandTag",
    javaName := "tags.CommandTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("tagStrings_CommandTag", JV.null), ("command", JV.null)],
    statics := #[],
    methods := #[
        ("setCommand_1", #["String"], false, m_setCommand_1), 
        ("getCommand_0", #[], false, m_getCommand_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CommandTag


