-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TrackedStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "TARGET_PATH_WINDOWS" (JV.str "\\target\\")
    JR.setField this "TARGET_PATH_UNIX" (JV.str "/target/")
    JR.setField this "HTML_TEMP" (JV.str "HTMLTemp")
    JR.setField this "APPLICATION" (JV.str "Application")
    JR.setField this "APP" (JV.str "\\app")
    JR.setField this "GIT_COMMAND" (JV.str "git")
    JR.setField this "CHANGE_DIRECTORY_OPTION" (JV.str "-C")
    JR.setField this "LIST_FILES_COMMAND" (JV.str "ls-files")
    JR.setField this "ERROR_UNMATCH_OPTION" (JV.str "--error-unmatch")
    JR.setField this "PATHSPEC_SEPARATOR" (JV.str "--")
    JR.setField this "SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE" (JV.str "-z")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TrackedStrings" "instance" (<- JR.new "TrackedStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TrackedStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TrackedStrings",
    javaName := "org.allbinary.logic.io.file.directory.TrackedStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TARGET_PATH_WINDOWS", JV.null), ("TARGET_PATH_UNIX", JV.null), ("HTML_TEMP", JV.null), ("APPLICATION", JV.null), ("APP", JV.null), ("GIT_COMMAND", JV.null), ("CHANGE_DIRECTORY_OPTION", JV.null), ("LIST_FILES_COMMAND", JV.null), ("ERROR_UNMATCH_OPTION", JV.null), ("PATHSPEC_SEPARATOR", JV.null), ("SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TrackedStrings


