-- Generated Code Do Not Modify
-- package org.allbinary.android
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullParcelable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullParcelable" "NULL_PARCELABLE" (<- JR.new "NullParcelable" #[])
    pure JV.null


def m_describeContents_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_writeToParcel_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dest : JV := (JR.arg jargs 0)
    let mut l_flags : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullParcelable",
    javaName := "org.allbinary.android.NullParcelable",
    super := "Object",
    interfaces := #["Parcelable"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_PARCELABLE", JV.null)],
    methods := #[
        ("describeContents_0", #[], false, m_describeContents_0), 
        ("writeToParcel_2", #["Parcel", "int"], false, m_writeToParcel_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullParcelable


