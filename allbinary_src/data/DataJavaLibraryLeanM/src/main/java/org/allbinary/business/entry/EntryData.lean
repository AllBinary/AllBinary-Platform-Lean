-- Generated Code Do Not Modify
-- package org.allbinary.business.entry
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EntryData

def jfields (this : JV) : JM JV := do
    JR.setField this "ID" (JV.str "ENTRY_ID")
    JR.setField this "ENCRYPTION" (JV.str "ENTRY_ENCRYPTION")
    JR.setField this "TIMECREATED" (JV.str "ENTRY_TIMECREATED")
    JR.setField this "LASTMODIFIED" (JV.str "ENTRY_LASTMODIFIED")
    JR.setField this "DEFAULT" (JV.str "ENTRY_DEFAULT")
    JR.setField this "SPECIAL" (JV.str "ENTRY_SPECIAL")
    JR.setField this "ENABLE" (JV.str "ENTRY_ENABLE")
    JR.setField this "YES" (JV.str "Yes")
    JR.setField this "NO" (JV.str "No")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "EntryData" "instance" (<- JR.new "EntryData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "EntryData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EntryData",
    javaName := "org.allbinary.business.entry.EntryData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ID", JV.null), ("ENCRYPTION", JV.null), ("TIMECREATED", JV.null), ("LASTMODIFIED", JV.null), ("DEFAULT", JV.null), ("SPECIAL", JV.null), ("ENABLE", JV.null), ("YES", JV.null), ("NO", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EntryData


