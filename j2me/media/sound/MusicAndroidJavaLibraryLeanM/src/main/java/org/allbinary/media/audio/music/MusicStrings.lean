-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MusicStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "SONG_EXTRA" (JV.str "SONG")
    JR.setField this "LEFT_VOLUME" (JV.str "LEFT_VOLUME")
    JR.setField this "RIGHT_VOLUME" (JV.str "RIGHT_VOLUME")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MusicStrings" "instance" (<- JR.new "MusicStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MusicStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MusicStrings",
    javaName := "org.allbinary.media.audio.music.MusicStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("SONG_EXTRA", JV.null), ("LEFT_VOLUME", JV.null), ("RIGHT_VOLUME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MusicStrings


