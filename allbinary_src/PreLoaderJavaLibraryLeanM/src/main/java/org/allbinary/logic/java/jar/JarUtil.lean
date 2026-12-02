-- Generated Code Do Not Modify
-- package org.allbinary.logic.java.jar
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_JarUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_show_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cache : JV := (<- JR.newArray "B" 1 #[(JV.int 1024)])
    try
        let mut l_conn : JV := (<- JR.call (<- JR.getField this "jarURL") "openConnection_0" #[])
        let mut l_jis : JV := (<- JR.new "JarInputStream" #[(<- JR.call l_conn "getInputStream_0" #[])])
        repeat
            if !(JR.truth (JV.bool true)) then break
            let mut l_entry : JV := (<- JR.call l_jis "getNextJarEntry_0" #[])
            if JR.truth (<- JR.ne l_entry JV.null) then
                if JR.truth (JR.not (<- JR.call l_entry "isDirectory_0" #[])) then
                    let mut l_offset : JV := (JR.asI (JV.int 0))
                    let mut l_i : JV := (JR.asI (JV.int 0))
                    repeat
                        l_i := (JR.asI (<- JR.call l_jis "read_3" #[l_cache, l_offset, (<- JR.sub (<- JR.alen l_cache) l_offset)]))
                        
                        if !(JR.truth (<- JR.ne (l_i) (JV.int (-1)))) then break
                        l_offset := (JR.castLike l_offset (<- JR.add l_offset l_i))
                        if JR.truth (<- JR.ge l_offset (<- JR.alen l_cache)) then
                            let mut l_newcache : JV := (<- JR.newArray "B" 1 #[(<- JR.add (<- JR.alen l_cache) (JV.int 1024))])
                            let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_cache, (JV.int 0), l_newcache, (JV.int 0), (<- JR.alen l_cache)])
                            l_cache := l_newcache
                            pure ()
                        pure ()
                    let mut l_tmp : JV := (<- JR.newArray "B" 1 #[l_offset])
                    let _ := (<- JR.callStatic "System" "arraycopy_5" #[l_cache, (JV.int 0), l_tmp, (JV.int 0), l_offset])
                    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.call l_entry "getName_0" #[])])
                    pure ()
                pure ()
            else
                break
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IOException"]) then
            let mut l_ex : JV := jex0
            let _ := (<- JR.call (<- JR.getStatic "System" "err") "println_1" #[l_ex])
            let _ := (<- JR.call l_ex "printStackTrace_0" #[])
            pure ()
        else
            throw jex0
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.new "JarUtil" #[(<- JR.new "URL" #[(JV.str "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")])]) "show_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jarURL : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "jarURL" l_jarURL
    pure this

initialize JR.registerClass {
    name := "JarUtil",
    javaName := "org.allbinary.logic.java.jar.JarUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("jarURL", JV.null)],
    statics := #[],
    methods := #[
        ("show_0", #[], false, m_show_0), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_1", #["URL"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_JarUtil


