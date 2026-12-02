-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ThemeComparator

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_compare_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_object2 : JV := (JR.arg jargs 1)
    let mut l_string : JV := l_anyType
    let mut l_string2 : JV := l_object2
    return (JR.asI (<- JR.call l_string "compareTo_1" #[l_string2]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ThemeComparator",
    javaName := "org.allbinary.business.category.store.theme.ThemeComparator",
    super := "Object",
    interfaces := #["Comparator"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("compare_2", #["Any", "Any"], false, m_compare_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ThemeComparator


