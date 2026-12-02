-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MediaDataFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "AVI" (<- JR.new "MediaData" #[(JV.str "avi")])
    JR.setField this "BMP" (<- JR.new "MediaData" #[(JV.str "bmp")])
    JR.setField this "CEL" (<- JR.new "MediaData" #[(JV.str "cel")])
    JR.setField this "FITS" (<- JR.new "MediaData" #[(JV.str "fits")])
    JR.setField this "FLI" (<- JR.new "MediaData" #[(JV.str "fli")])
    JR.setField this "GBR" (<- JR.new "MediaData" #[(JV.str "gbr")])
    JR.setField this "GIF" (<- JR.new "MediaData" #[(JV.str "gif")])
    JR.setField this "GIH" (<- JR.new "MediaData" #[(JV.str "gih")])
    JR.setField this "JPG" (<- JR.new "MediaData" #[(JV.str "jpg")])
    JR.setField this "PIX" (<- JR.new "MediaData" #[(JV.str "pix")])
    JR.setField this "PNG" (<- JR.new "MediaData" #[(JV.str "png")])
    JR.setField this "PNM" (<- JR.new "MediaData" #[(JV.str "pnm")])
    JR.setField this "PSD" (<- JR.new "MediaData" #[(JV.str "psd")])
    JR.setField this "PSP" (<- JR.new "MediaData" #[(JV.str "psp")])
    JR.setField this "PS" (<- JR.new "MediaData" #[(JV.str "ps")])
    JR.setField this "SGI" (<- JR.new "MediaData" #[(JV.str "SGI")])
    JR.setField this "SWF" (<- JR.new "MediaData" #[(JV.str "swf")])
    JR.setField this "TGA" (<- JR.new "MediaData" #[(JV.str "tga")])
    JR.setField this "TIFF" (<- JR.new "MediaData" #[(JV.str "tiff")])
    JR.setField this "WMF" (<- JR.new "MediaData" #[(JV.str "wmf")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MediaDataFactory" "instance" (<- JR.new "MediaDataFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MediaDataFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MediaDataFactory",
    javaName := "org.allbinary.logic.visual.media.MediaDataFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("AVI", JV.null), ("BMP", JV.null), ("CEL", JV.null), ("FITS", JV.null), ("FLI", JV.null), ("GBR", JV.null), ("GIF", JV.null), ("GIH", JV.null), ("JPG", JV.null), ("PIX", JV.null), ("PNG", JV.null), ("PNM", JV.null), ("PSD", JV.null), ("PSP", JV.null), ("PS", JV.null), ("SGI", JV.null), ("SWF", JV.null), ("TGA", JV.null), ("TIFF", JV.null), ("WMF", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MediaDataFactory


