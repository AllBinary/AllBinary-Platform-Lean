-- Generated Code Do Not Modify
-- package org.allbinary.media.image.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonSearchResultsEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getImageComparisonSearch_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageComparisonSearch")


def m_setImageComparisonSearch_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonSearch : JV := (JR.arg jargs 0)
    JR.setField this "imageComparisonSearch" l_imageComparisonSearch
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_imageComparisonSearch : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_anyType]
    let _ <- jfields this
    let _ := (<- JR.call this "setImageComparisonSearch_1" #[l_imageComparisonSearch])
    pure this

initialize JR.registerClass {
    name := "ImageComparisonSearchResultsEvent",
    javaName := "org.allbinary.media.image.search.ImageComparisonSearchResultsEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageComparisonSearch", JV.null)],
    statics := #[],
    methods := #[
        ("getImageComparisonSearch_0", #[], false, m_getImageComparisonSearch_0), 
        ("setImageComparisonSearch_1", #["ImageComparisonSearch"], false, m_setImageComparisonSearch_1), 
        ("jinit_2", #["Any", "ImageComparisonSearch"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonSearchResultsEvent


