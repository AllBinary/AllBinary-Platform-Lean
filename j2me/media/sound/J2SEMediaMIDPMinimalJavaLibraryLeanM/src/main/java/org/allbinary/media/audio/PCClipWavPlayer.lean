-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PCClipWavPlayer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "clip" (<- JR.new "NullClip" #[])
    JR.setField this "sourceFormat" (<- JR.getStatic "NullAudioFormat" "NULL_AUDIO_FORMAT")
    JR.setField this "samples" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_BYTE_ARRAY")
    JR.setField this "rate" (JR.asI (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE"))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMediaTime_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        let mut l_position : JV := (JR.asJ (<- JR.call (<- JR.getField this "clip") "getMicrosecondPosition_0" #[]))
        let mut l_duration : JV := (JR.asJ (<- JR.call (<- JR.getField this "clip") "getMicrosecondLength_0" #[]))
        let mut l_offset : JV := (JR.asJ (<- JR.cond (<- JR.cand (<- JR.lt (<- JR.callInherited this "PCClipWavPlayer" "getLoopCount_0" #[]) (JV.int 0)) (do pure (<- JR.gt l_duration (JV.long 0)))) (do pure (<- JR.rem l_position l_duration)) (do pure l_position)))
        return (JR.asJ (<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toD l_offset) (JR.toD (<- JR.getField this "rate"))) (JR.toD (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE")))]))
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_setMediaTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_micros : JV := (JR.asJ (JR.arg jargs 0))
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        let mut l_position : JV := (JR.asJ (JR.toJ (<- JR.callStatic "Math" "max_2" #[(JV.long 0), (<- JR.callStatic "Math" "min_2" #[(<- JR.callStatic "Math" "round_1" #[(<- JR.div (<- JR.mul (JR.toD l_micros) (JR.toD (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE"))) (JR.toD (<- JR.getField this "rate")))]), (<- JR.call (<- JR.getField this "clip") "getMicrosecondLength_0" #[])])])))
        let _ := (<- JR.call (<- JR.getField this "clip") "setMicrosecondPosition_1" #[l_position])
        if JR.truth (JR.not (<- JR.call (<- JR.getField this "clip") "isRunning_0" #[])) then
            JR.setField this "nextStartMicros" (JR.asJ l_position)
            pure ()
        return (JR.asJ (<- JR.call this "getMediaTime_0" #[]))
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_open_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newRate : JV := (JR.asI (JR.arg jargs 0))
    let mut l_frequency : JV := (JR.asF (<- JR.div (<- JR.mul (<- JR.call (<- JR.getField this "sourceFormat") "getSampleRate_0" #[]) l_newRate) (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE")))
    let mut l_playback : JV := (<- JR.new "AudioFormat" #[(<- JR.call (<- JR.getField this "sourceFormat") "getEncoding_0" #[]), l_frequency, (<- JR.call (<- JR.getField this "sourceFormat") "getSampleSizeInBits_0" #[]), (<- JR.call (<- JR.getField this "sourceFormat") "getChannels_0" #[]), (<- JR.call (<- JR.getField this "sourceFormat") "getFrameSize_0" #[]), l_frequency, (<- JR.call (<- JR.getField this "sourceFormat") "isBigEndian_0" #[])])
    let mut l_raw : JV := (<- JR.new "AudioInputStream" #[(<- JR.new "ByteArrayInputStream" #[(<- JR.getField this "samples")]), l_playback, (<- JR.div (<- JR.alen (<- JR.getField this "samples")) (<- JR.call l_playback "getFrameSize_0" #[]))])
    let mut l_output : JV := (<- JR.cond (<- JR.cand (<- JR.eq (<- JR.call (<- JR.getField this "sourceFormat") "getChannels_0" #[]) (JV.int 1)) (do pure (<- JR.eq (<- JR.call (<- JR.getField this "sourceFormat") "getSampleSizeInBits_0" #[]) (JV.int 16)))) (do pure (<- JR.new "AudioFormat" #[(<- JR.call (<- JR.getField this "sourceFormat") "getEncoding_0" #[]), (<- JR.call (<- JR.getField this "sourceFormat") "getSampleRate_0" #[]), (JV.int 16), (JV.int 2), (JV.int 4), (<- JR.call (<- JR.getField this "sourceFormat") "getFrameRate_0" #[]), (<- JR.call (<- JR.getField this "sourceFormat") "isBigEndian_0" #[])])) (do pure (<- JR.getField this "sourceFormat")))
    let mut l_opened : JV := (<- JR.callStatic "AudioSystem" "getClip_0" #[])
    try
        if true then
            let mut l_stream : JV := (<- JR.cond (<- JR.cand (<- JR.eq l_newRate (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE")) (do pure (<- JR.eq l_output (<- JR.getField this "sourceFormat")))) (do pure l_raw) (do pure (<- JR.callStatic "AudioSystem" "getAudioInputStream_2" #[l_output, l_raw])))
            let mut l_jtrP1 : JV := JV.null
            try
                let _ := (<- JR.call l_opened "open_1" #[l_stream])
                if JR.truth (<- JR.callStatic "Boolean" "parseBoolean_1" #[(<- JR.callStatic "System" "getProperty_2" #[(JV.str "allbinary.test.mute"), (JV.str "false")])]) then
                    if JR.truth (JR.not (<- JR.call l_opened "isControlSupported_1" #[(<- JR.getStatic "BooleanControl_Type" "MUTE")])) then
                        throw (<- JR.new "IllegalStateException" #[(JV.str "The test requires a mute-capable mixer")])
                    let _ := (<- JR.call ((<- JR.call l_opened "getControl_1" #[(<- JR.getStatic "BooleanControl_Type" "MUTE")])) "setValue_1" #[(JV.bool true)])
                    pure ()
                let _ := (<- JR.call l_opened "addLineListener_1" #[this])
                return l_opened
            catch jex4 =>
                if (<- JR.isInstanceOfAny jex4 #["Throwable"]) then
                    let mut l_jtrT1 : JV := jex4
                    l_jtrP1 := l_jtrT1
                    throw l_jtrT1
                else
                    throw jex4
            finally
                if JR.truth (<- JR.ne l_stream JV.null) then
                    if JR.truth (<- JR.ne l_jtrP1 JV.null) then
                        try
                            let _ := (<- JR.call l_stream "close_0" #[])
                            pure ()
                        catch jex5 =>
                            if (<- JR.isInstanceOfAny jex5 #["Throwable"]) then
                                let mut l_jtrX1 : JV := jex5
                                let _ := (<- JR.call l_jtrP1 "addSuppressed_1" #[l_jtrX1])
                                pure ()
                            else
                                throw jex5
                        pure ()
                    else
                        let _ := (<- JR.call l_stream "close_0" #[])
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_failure : JV := jex3
            let _ := (<- JR.call l_opened "close_0" #[])
            throw l_failure
        else
            throw jex3
    pure JV.null


def m_getRate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        return (JR.asI (<- JR.getField this "rate"))
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_getMinRate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.div (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE") (JV.int 2)))


def m_getMaxRate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.mul (<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE") (JV.int 4)))


def m_setRate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requested : JV := (JR.asI (JR.arg jargs 0))
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        let mut l_next : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(<- JR.call this "getMaxRate_0" #[]), (<- JR.callStatic "Math" "max_2" #[(<- JR.call this "getMinRate_0" #[]), l_requested])]))
        if JR.truth (<- JR.cor (<- JR.eq l_next (<- JR.getField this "rate")) (do pure (JR.not (<- JR.call (<- JR.getField this "clip") "isOpen_0" #[])))) then
            return (JR.asI (<- JR.getField this "rate"))
        try
            let mut l_replacement : JV := (<- JR.call this "open_1" #[l_next])
            let mut l_previous : JV := (<- JR.getField this "clip")
            let mut l_volume : JV := (JR.asF (<- JR.call this "getVolume_0" #[]))
            let mut l_active : JV := (<- JR.call l_previous "isRunning_0" #[])
            let mut l_position : JV := (JR.asJ (<- JR.call this "getMediaTime_0" #[]))
            let _ := (<- JR.call l_previous "removeLineListener_1" #[this])
            let _ := (<- JR.call l_previous "stop_0" #[])
            JR.setField this "clip" l_replacement
            JR.setField this "rate" (JR.asI l_next)
            let _ := (<- JR.call l_previous "close_0" #[])
            let _ := (<- JR.call this "setVolumeF_1" #[(<- JR.callStatic "Math" "min_2" #[(JV.float 1.0), l_volume])])
            let _ := (<- JR.call this "setMediaTime_1" #[l_position])
            if JR.truth l_active then
                JR.setField this "nextStartMicros" (JR.asJ (JV.long 0))
                let _ := (<- JR.call l_replacement "loop_1" #[(<- JR.call this "clipRepeatCount_0" #[])])
                let _ := (<- JR.call l_replacement "start_0" #[])
                pure ()
            pure ()
        catch jex6 =>
            if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
                let mut l_failure : JV := jex6
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "PROCESS"), l_failure])
                pure ()
            else
                throw jex6
        return (JR.asI (<- JR.getField this "rate"))
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        JR.setField this "request" (JR.inc (<- JR.getField this "request"))
        let _ := (<- JR.call (<- JR.getField this "clip") "removeLineListener_1" #[this])
        let _ := (<- JR.call (<- JR.getField this "clip") "stop_0" #[])
        let _ := (<- JR.call (<- JR.getField this "clip") "close_0" #[])
        JR.setField this "samples" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_BYTE_ARRAY")
        let _ := (<- JR.callInherited this "PCClipWavPlayer" "setState_1" #[(<- JR.getStatic "Player" "CLOSED")])
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_getContentType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        let _ := (<- JR.callInherited this "PCClipWavPlayer" "setState_1" #[(<- JR.getStatic "Player" "STARTED")])
        let jtemp4 : JV := (JR.inc (<- JR.getField this "request"))
        JR.setField this "request" jtemp4
        let mut l_token : JV := (JR.asJ jtemp4)
        let _ := (<- JR.call (<- JR.callStatic "MusicThreadPool" "getInstance_0" #[]) "runTask_1" #[(<- JR.newWith "PCClipWavPlayer_jAnon1" this #[("jc_token", l_token)] #[])])
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_clipRepeatCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (<- JR.callInherited this "PCClipWavPlayer" "getLoopCount_0" #[]))
    return (JR.asI (<- JR.cond (<- JR.lt l_count (JV.int 0)) (do pure (<- JR.getStatic "Clip" "LOOP_CONTINUOUSLY")) (do pure (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.sub l_count (JV.int 1))]))))


def m_start2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_token : JV := (JR.asJ (JR.arg jargs 0))
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        if JR.truth (<- JR.cor (<- JR.ne l_token (<- JR.getField this "request")) (do pure (<- JR.eq (<- JR.callInherited this "PCClipWavPlayer" "getState_0" #[]) (<- JR.getStatic "Player" "CLOSED")))) then
            return JV.null
        let _ := (<- JR.call (<- JR.getField this "clip") "setMicrosecondPosition_1" #[(<- JR.getField this "nextStartMicros")])
        JR.setField this "nextStartMicros" (JR.asJ (JV.long 0))
        let _ := (<- JR.call (<- JR.getField this "clip") "loop_1" #[(<- JR.call this "clipRepeatCount_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "clip") "start_0" #[])
        let _ := (<- JR.callSuper "BasicPlayer" this "start_0" #[])
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        JR.setField this "request" (JR.inc (<- JR.getField this "request"))
        let _ := (<- JR.call (<- JR.getField this "clip") "stop_0" #[])
        let _ := (<- JR.callSuper "BasicPlayer" this "stop_0" #[])
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_getControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_controlType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.call (JV.str "RateControl") "equals_1" #[l_controlType]) (do pure (<- JR.call (JV.str "javax.microedition.media.control.RateControl") "equals_1" #[l_controlType]))) then
        return this
    return (<- JR.new "NullControl" #[])


def m_getControls_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.arrayOf "L" #[this])


def m_setVolume_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 1))
    let mut l_louder : JV := (JR.asI (<- JR.callStatic "Math" "max_2" #[l_leftVolume, l_rightVolume]))
    let _ := (<- JR.call this "setVolumeF_1" #[(<- JR.div (JR.toF l_louder) (JV.float 100.0))])
    if JR.truth (<- JR.call (<- JR.getField this "clip") "isControlSupported_1" #[(<- JR.getStatic "FloatControl_Type" "BALANCE")]) then
        let mut l_balance : JV := (<- JR.call (<- JR.getField this "clip") "getControl_1" #[(<- JR.getStatic "FloatControl_Type" "BALANCE")])
        let _ := (<- JR.call l_balance "setValue_1" #[(<- JR.cond (<- JR.eq l_louder (JV.int 0)) (do pure (JV.int 0)) (do pure (<- JR.div (JR.toF ((<- JR.sub l_rightVolume l_leftVolume))) (JR.toF l_louder))))])
        pure ()
    pure JV.null


def m_getVolume_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_masterGainFloatControl : JV := (<- JR.call (<- JR.getField this "clip") "getControl_1" #[(<- JR.getStatic "FloatControl_Type" "MASTER_GAIN")])
    return (JR.asF (JR.toF (<- JR.callStatic "Math" "pow_2" #[(JV.float 10.0), (<- JR.div (JR.toF (<- JR.call l_masterGainFloatControl "getValue_0" #[])) (JV.float 20.0))])))


def m_setVolumeF_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_volume : JV := (JR.asF (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.lt l_volume (JV.float 0.0)) (do pure (<- JR.gt l_volume (JV.float 1.0)))) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Volume: ") l_volume)])
    let mut l_masterGainFloatControl : JV := (<- JR.call (<- JR.getField this "clip") "getControl_1" #[(<- JR.getStatic "FloatControl_Type" "MASTER_GAIN")])
    let mut l_gain : JV := (JR.asF (<- JR.cond (<- JR.eq l_volume (JV.float 0.0)) (do pure (<- JR.call l_masterGainFloatControl "getMinimum_0" #[])) (do pure (<- JR.mul (JV.float 20.0) (JR.toF (<- JR.callStatic "Math" "log10_1" #[l_volume]))))))
    let _ := (<- JR.call l_masterGainFloatControl "setValue_1" #[(<- JR.callStatic "Math" "max_2" #[(<- JR.call l_masterGainFloatControl "getMinimum_0" #[]), (<- JR.callStatic "Math" "min_2" #[l_gain, (<- JR.call l_masterGainFloatControl "getMaximum_0" #[])])])])
    pure JV.null


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call (<- JR.getField this "clip") "getMicrosecondLength_0" #[]) (JV.long 1000)))


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let jmonitor <- JR.enterMonitor (<- JR.getInherited this "PCClipWavPlayer" "lockObject")
    try
        if JR.truth (<- JR.cor (<- JR.ne (<- JR.call l_event "getLine_0" #[]) (<- JR.getField this "clip")) (do pure (<- JR.eq (<- JR.callInherited this "PCClipWavPlayer" "getState_0" #[]) (<- JR.getStatic "Player" "CLOSED")))) then
            return JV.null
        if JR.truth (<- JR.call (<- JR.call l_event "getType_0" #[]) "equals_1" #[(<- JR.getStatic "LineEvent_Type" "STOP")]) then
            if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "clip") "isRunning_0" #[]) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "clip") "getFramePosition_0" #[]) (<- JR.call (<- JR.getField this "clip") "getFrameLength_0" #[])))) then
                return JV.null
            let _ := (<- JR.callInherited this "PCClipWavPlayer" "setState_1" #[(<- JR.getStatic "Player" "PREFETCHED")])
            let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "PCClipWavPlayer" "listenersList") "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_listener : JV := (<- JR.call (<- JR.getInherited this "PCClipWavPlayer" "listenersList") "get_1" #[l_index])
                    let _ := (<- JR.call l_listener "playerUpdate_3" #[this, (<- JR.getStatic "PlayerListener" "END_OF_MEDIA"), JV.null])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        pure ()
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicPlayer" this #[]
    let _ <- jfields this
    try
        if true then
            let mut l_audio : JV := (<- JR.callStatic "AudioSystem" "getAudioInputStream_1" #[l_inputStream])
            let mut l_jtrP2 : JV := JV.null
            try
                JR.setField this "sourceFormat" (<- JR.call l_audio "getFormat_0" #[])
                let mut l_bytes : JV := (<- JR.new "ByteArrayOutputStream" #[])
                let mut l_buffer : JV := (<- JR.newArray "B" 1 #[(JV.int 8192)])
                let mut l_count : JV := (JR.asI (JV.int 0))
                repeat
                    l_count := (JR.asI (<- JR.call l_audio "read_1" #[l_buffer]))
                    
                    if !(JR.truth (<- JR.ne (l_count) (JV.int (-1)))) then break
                    let _ := (<- JR.call l_bytes "write_3" #[l_buffer, (JV.int 0), l_count])
                    pure ()
                JR.setField this "samples" (<- JR.call l_bytes "toByteArray_0" #[])
                JR.setField this "clip" (<- JR.call this "open_1" #[(<- JR.getStatic "PCClipWavPlayer" "NORMAL_RATE")])
                pure ()
            catch jex1 =>
                if (<- JR.isInstanceOfAny jex1 #["Throwable"]) then
                    let mut l_jtrT2 : JV := jex1
                    l_jtrP2 := l_jtrT2
                    throw l_jtrT2
                else
                    throw jex1
            finally
                if JR.truth (<- JR.ne l_audio JV.null) then
                    if JR.truth (<- JR.ne l_jtrP2 JV.null) then
                        try
                            let _ := (<- JR.call l_audio "close_0" #[])
                            pure ()
                        catch jex2 =>
                            if (<- JR.isInstanceOfAny jex2 #["Throwable"]) then
                                let mut l_jtrX2 : JV := jex2
                                let _ := (<- JR.call l_jtrP2 "addSuppressed_1" #[l_jtrX2])
                                pure ()
                            else
                                throw jex2
                        pure ()
                    else
                        let _ := (<- JR.call l_audio "close_0" #[])
                        pure ()
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_failure : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "CONSTRUCTOR"), l_failure])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "PCClipWavPlayer",
    javaName := "org.allbinary.media.audio.PCClipWavPlayer",
    super := "BasicPlayer",
    interfaces := #["LineListener", "RateControl"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("clip", JV.null), ("sourceFormat", JV.null), ("samples", JV.null), ("rate", (JV.int 0)), ("nextStartMicros", (JV.long 0)), ("request", (JV.long 0))],
    statics := #[("NORMAL_RATE", (JR.asI (JV.int 100000)))],
    methods := #[
        ("getMediaTime_0", #[], false, m_getMediaTime_0), 
        ("setMediaTime_1", #["long"], false, m_setMediaTime_1), 
        ("open_1", #["int"], false, m_open_1), 
        ("getRate_0", #[], false, m_getRate_0), 
        ("getMinRate_0", #[], false, m_getMinRate_0), 
        ("getMaxRate_0", #[], false, m_getMaxRate_0), 
        ("setRate_1", #["int"], false, m_setRate_1), 
        ("close_0", #[], false, m_close_0), 
        ("getContentType_0", #[], false, m_getContentType_0), 
        ("start_0", #[], false, m_start_0), 
        ("clipRepeatCount_0", #[], false, m_clipRepeatCount_0), 
        ("start2_1", #["long"], false, m_start2_1), 
        ("stop_0", #[], false, m_stop_0), 
        ("getControl_1", #["String"], false, m_getControl_1), 
        ("getControls_0", #[], false, m_getControls_0), 
        ("setVolume_2", #["int", "int"], false, m_setVolume_2), 
        ("getVolume_0", #[], false, m_getVolume_0), 
        ("setVolumeF_1", #["float"], false, m_setVolumeF_1), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("update_1", #["LineEvent"], false, m_update_1), 
        ("jinit_1", #["InputStream"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCClipWavPlayer


namespace jclass_PCClipWavPlayer_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.outer this 1) "start2_1" #[(<- JR.getField this "jc_token")])
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon1" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon1" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex7
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PCClipWavPlayer_jAnon1",
    javaName := "org.allbinary.media.audio.PCClipWavPlayer$1",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_token", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCClipWavPlayer_jAnon1


