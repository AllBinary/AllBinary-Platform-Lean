-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageIconUnique

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "id"))


def m_setId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "id" (JR.asI l_id)
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "ImageIcon" this #[l_bufferedImage]
    let _ <- jfields this
    let _ := (<- JR.call this "setId_1" #[l_index])
    pure this

initialize JR.registerClass {
    name := "ImageIconUnique",
    javaName := "org.allbinary.image.gui.ImageIconUnique",
    super := "ImageIcon",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getId_0", #[], false, m_getId_0), 
        ("setId_1", #["int"], false, m_setId_1), 
        ("jinit_2", #["BufferedImage", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageIconUnique


