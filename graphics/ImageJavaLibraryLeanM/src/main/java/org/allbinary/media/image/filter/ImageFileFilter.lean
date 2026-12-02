-- Generated Code Do Not Modify
-- package org.allbinary.media.image.filter
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageFileFilter

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_accept_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_f : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_f "isDirectory_0" #[]) then
        return (JV.bool true)
    let mut l_s : JV := (<- JR.call l_f "getName_0" #[])
    let mut l_i : JV := (JR.asI (<- JR.call l_s "lastIndexOf_1" #[(JV.char 46)]))
    if JR.truth (<- JR.cand (<- JR.gt l_i (JV.int 0)) (do pure (<- JR.lt l_i (<- JR.sub (<- JR.call l_s "length_0" #[]) (JV.int 1))))) then
        let mut l_ext : JV := (<- JR.call (<- JR.call l_s "substring_1" #[(<- JR.add l_i (JV.int 1))]) "toLowerCase_0" #[])
        if JR.truth (<- JR.cor (<- JR.call l_ext "equals_1" #[(JV.str "jpg")]) (do pure (<- JR.call l_ext "equals_1" #[(JV.str "jpeg")]))) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_getDescription_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "Accepts .jpg and .jpeg files")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "FileFilter" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageFileFilter",
    javaName := "org.allbinary.media.image.filter.ImageFileFilter",
    super := "FileFilter",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("accept_1", #["File"], false, m_accept_1), 
        ("getDescription_0", #[], false, m_getDescription_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageFileFilter


