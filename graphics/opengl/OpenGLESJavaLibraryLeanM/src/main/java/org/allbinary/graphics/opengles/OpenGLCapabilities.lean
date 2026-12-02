-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLCapabilities

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "CUSTOM_GL_SURFACE_VIEW" (JV.bool true)
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "initialized" (JV.bool false)
    JR.setField this "glVersionString" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "glShaderVersionString" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "shaderVersion" (JR.asI (JV.int 0))
    JR.setField this "glRenderer" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "glVendor" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "glExtensions" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "acceleratedString" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "maxTextureSize" (JR.asI (JV.int 64))
    JR.setField this "VERSION_1_0" (JV.str "1.0")
    JR.setField this "VERSION_1_1" (JV.str "1.1")
    JR.setField this "VERSION_2_0" (JV.str "2.0")
    JR.setField this "VERSION_3_0" (JV.str "3.0")
    JR.setField this "VERSION_3_1" (JV.str "3.1")
    JR.setField this "VERSION_3_2" (JV.str "3.2")
    JR.setField this "VERSION_HIGHER_THAN_EXISTS" (JV.str "999.999")
    JR.setField this "VERSION_UNK" (JV.str "Unk")
    JR.setField this "GL_EXT_GPU_SHADER_100" (JV.str "GL_ARB_shading_language_100")
    JR.setField this "GL_EXT_GPU_SHADER4" (JV.str "GL_EXT_gpu_shader4")
    JR.setField this "glVersion" (<- JR.getField this "glVersionString")
    JR.setField this "glInstanceVersion" (<- JR.getField this "VERSION_UNK")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLCapabilities" "instance" (<- JR.new "OpenGLCapabilities" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLCapabilities" "instance")


def m_isInitialized_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "initialized")


def m_requireInitialization_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_initCapabilities_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_METHOD_NAME : JV := (JV.str "initGLCapabilities")
    try
        let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
        let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
        let mut l_openGLImageSpecificFactory : JV := (<- JR.callStatic "OpenGLImageSpecificFactory" "getInstance_0" #[])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        JR.setField this "glVersionString" (<- JR.call l_gl "glGetString_1" #[(<- JR.getStatic "GL10" "GL_VERSION")])
        let mut l_GL_SHADING_LANGUAGE_VERSION : JV := (JR.asI (JV.int (JR.wrapI 0x8b8c)))
        JR.setField this "glShaderVersionString" (<- JR.call l_gl "glGetString_1" #[l_GL_SHADING_LANGUAGE_VERSION])
        if JR.truth (<- JR.eq (<- JR.getField this "glShaderVersionString") JV.null) then
            JR.setField this "glShaderVersionString" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
            pure ()
        try
            if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "glShaderVersionString") JV.null) (do pure (<- JR.ge (<- JR.call (<- JR.getField this "glShaderVersionString") "indexOf_1" #[(JV.char 46)]) (JV.int 0)))) then
                let mut l_startIndex : JV := (JR.asI (<- JR.call (<- JR.getField this "glShaderVersionString") "lastIndexOf_1" #[(JV.char 32)]))
                if JR.truth (<- JR.ge l_startIndex (JV.int 0)) then
                    JR.setField this "glShaderVersionString" (<- JR.call (<- JR.getField this "glShaderVersionString") "substring_1" #[(<- JR.add l_startIndex (JV.int 1))])
                    pure ()
                JR.setField this "shaderVersion" (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.getField this "glShaderVersionString") "replace_2" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "PERIOD"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])]))
                pure ()
            pure ()
        catch jex1 =>
            if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                let mut l_e : JV := jex1
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, l_METHOD_NAME, l_e])
                pure ()
            else
                throw jex1
        JR.setField this "glRenderer" (<- JR.call l_gl "glGetString_1" #[(<- JR.getStatic "GL10" "GL_RENDERER")])
        JR.setField this "glVendor" (<- JR.call l_gl "glGetString_1" #[(<- JR.getStatic "GL10" "GL_VENDOR")])
        JR.setField this "glExtensions" (<- JR.call l_gl "glGetString_1" #[(<- JR.getStatic "GL10" "GL_EXTENSIONS")])
        if JR.truth (<- JR.ge (<- JR.call (<- JR.getField this "glExtensions") "indexOf_1" #[(<- JR.getField this "GL_EXT_GPU_SHADER_100")]) (JV.int 0)) then
            JR.setField this "glExtensionGPUShader100" (JV.bool true)
            pure ()
        else
            JR.setField this "glExtensionGPUShader100" (JV.bool false)
            pure ()
        if JR.truth (<- JR.ge (<- JR.call (<- JR.getField this "glExtensions") "indexOf_1" #[(<- JR.getField this "GL_EXT_GPU_SHADER4")]) (JV.int 0)) then
            JR.setField this "glExtensionGPUShader4" (JV.bool true)
            pure ()
        else
            JR.setField this "glExtensionGPUShader4" (JV.bool false)
            pure ()
        if JR.truth (<- JR.eq (<- JR.getField this "glRenderer") JV.null) then
            JR.setField this "glRenderer" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
            pure ()
        if JR.truth (<- JR.ge (<- JR.call (<- JR.call (<- JR.getField this "glRenderer") "toLowerCase_0" #[]) "indexOf_1" #[(JV.str "pixelflinger")]) (JV.int 0)) then
            JR.setField this "acceleratedString" (<- JR.concat (JV.str "Probably Not for ") (<- JR.getField this "glRenderer"))
            JR.setField this "possiblyAccelerated" (JV.bool false)
            pure ()
        else
            JR.setField this "acceleratedString" (<- JR.concat (JV.str "Probably for ") (<- JR.getField this "glRenderer"))
            JR.setField this "possiblyAccelerated" (JV.bool true)
            pure ()
        JR.setField this "glExtensionDrawTexture" (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.getField this "glVersionString") JV.null) then
            JR.setField this "glVersionString" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
            JR.setField this "glVersion" (<- JR.getField this "VERSION_UNK")
            pure ()
        else
            if JR.truth (<- JR.ge (<- JR.call (<- JR.getField this "glVersionString") "indexOf_1" #[(JV.str " 1.0")]) (JV.int 0)) then
                JR.setField this "glVersion" (<- JR.getField this "VERSION_1_0")
                pure ()
            else
                if JR.truth (<- JR.ge (<- JR.call (<- JR.getField this "glVersionString") "indexOf_1" #[(JV.str " 1.1")]) (JV.int 0)) then
                    JR.setField this "glVersion" (<- JR.getField this "VERSION_1_1")
                    pure ()
                else
                    JR.setField this "glVersion" (<- JR.getField this "VERSION_UNK")
                    pure ()
        if JR.truth (<- JR.instanceOf l_gl "GL11") then
            JR.setField this "glInstanceVersion" (<- JR.getField this "VERSION_1_1")
            pure ()
        else
            if JR.truth (<- JR.instanceOf l_gl "GL10") then
                JR.setField this "glInstanceVersion" (<- JR.getField this "VERSION_1_0")
                pure ()
        if JR.truth (<- JR.eq (<- JR.getField this "glVendor") JV.null) then
            JR.setField this "glVendor" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
            pure ()
        if JR.truth (<- JR.eq (<- JR.getField this "glExtensions") JV.null) then
            JR.setField this "glExtensions" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
            pure ()
        if JR.truth (<- JR.getField this "possiblyAccelerated") then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "VBO:?")]) "appendboolean_1" #[((<- JR.eq (<- JR.getField this "glInstanceVersion") (<- JR.getField this "VERSION_1_1")))]) "append_1" #[(JV.str "||")]) "appendboolean_1" #[(<- JR.call this "isExtension_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_VERTEX_BUFFER_OBJECT")])]) "toString_0" #[]), this, l_METHOD_NAME])
            if JR.truth ((<- JR.cor (<- JR.eq (<- JR.getField this "glInstanceVersion") (<- JR.getField this "VERSION_1_1")) (do pure (<- JR.call this "isExtension_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_VERTEX_BUFFER_OBJECT")])))) then
                if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
                    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "VBO implementation was detected, but disabled by default for Android"), this, l_METHOD_NAME])
                    pure ()
                else
                    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "VBO implementation was detected, but disabled for now"), this, l_METHOD_NAME])
                    pure ()
                pure ()
            pure ()
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        if JR.truth (<- JR.call l_features "isDefault_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_AUTO_SELECT")]) then
            if JR.truth (<- JR.getField this "vertexBufferObjectSupport") then
                let _ := (<- JR.call l_openGLImageSpecificFactory "setImageFactory_1" #[(<- JR.new "OpenGLESGL11VBOImageFactory" #[])])
                pure ()
            else
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "OpenGL is on but ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_DRAW_TEXTURE")])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " was not available")])
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, l_METHOD_NAME])
                let _ := (<- JR.call l_openGLImageSpecificFactory "setImageFactory_1" #[(<- JR.new "OpenGLESGL10ImageFactory" #[])])
                pure ()
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_AUTO_SELECT")])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is not on")])
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, l_METHOD_NAME])
            let _ := (<- JR.call l_openGLImageSpecificFactory "setImageFactory_1" #[(<- JR.new "OpenGLESGL10ImageFactory" #[])])
            pure ()
        let mut l_maxTextureSizeArray : JV := (<- JR.newArray "I" 1 #[(JV.int 1)])
        let _ := (<- JR.call l_gl "glGetIntegerv_3" #[(<- JR.getStatic "GL10" "GL_MAX_TEXTURE_SIZE"), l_maxTextureSizeArray, (JV.int 0)])
        JR.setField this "maxTextureSize" (JR.asI (<- JR.aget l_maxTextureSizeArray (JV.int 0)))
        JR.setField this "initialized" (JV.bool true)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, l_METHOD_NAME, l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_isExtension_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameFeature : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "glExtensions") "indexOf_1" #[(<- JR.call l_gameFeature "getName_0" #[])]))
    if JR.truth (<- JR.ge l_index (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_isGlExtensionDrawTexture_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glExtensionDrawTexture")


def m_isGlExtensionGPUShader100_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "glExtensionGPUShader100")


def m_isGlExtensionGPUShader4_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glExtensionGPUShader4")


def m_getGlVersion_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glVersion")


def m_getGlVersionString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glVersionString")


def m_getGlShaderVersion_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glShaderVersionString")


def m_isGlThreedDrawTexture_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glThreedDrawTexture")


def m_getGlRenderer_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "glRenderer")


def m_isVertexBufferObjectSupport_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "requireInitialization_0" #[])
    return (<- JR.getField this "vertexBufferObjectSupport")


def m_isTextureSizeValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_widthAndHeight : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call this "requireInitialization_0" #[])
    if JR.truth (<- JR.ge (<- JR.getField this "maxTextureSize") l_widthAndHeight) then
        return (JV.bool true)
    return (JV.bool false)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "GL_VERSION: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "glVersionString")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " GL_SHADING_LANGUAGE_VERSION: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "glShaderVersionString")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " GL_RENDERER: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "glRenderer")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " GL_VENDOR: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "glVendor")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Is Accelerated: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "acceleratedString")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VBO Support: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isVertexBufferObjectSupport_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Max Texture Size: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "maxTextureSize")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " GL_EXTENSIONS: ")])
    try
        let mut l_tokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField l_commonSeps "SPACE")])
        let mut l_list : JV := (<- JR.call l_tokenizer "getTokensFromString_2" #[(<- JR.getField this "glExtensions"), (<- JR.new "BasicArrayListD" #[])])
        let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "stringUtil") "toString_1" #[(<- JR.aget (<- JR.getField l_list "objectArray") l_index)])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "TOSTRING"), l_e])
            pure ()
        else
            throw jex2
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLCapabilities",
    javaName := "org.allbinary.graphics.opengles.OpenGLCapabilities",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("CUSTOM_GL_SURFACE_VIEW", (JV.bool false)), ("stringUtil", JV.null), ("initialized", (JV.bool false)), ("glVersionString", JV.null), ("glShaderVersionString", JV.null), ("shaderVersion", (JV.int 0)), ("glRenderer", JV.null), ("glVendor", JV.null), ("glExtensions", JV.null), ("possiblyAccelerated", (JV.bool false)), ("acceleratedString", JV.null), ("maxTextureSize", (JV.int 0)), ("VERSION_1_0", JV.null), ("VERSION_1_1", JV.null), ("VERSION_2_0", JV.null), ("VERSION_3_0", JV.null), ("VERSION_3_1", JV.null), ("VERSION_3_2", JV.null), ("VERSION_HIGHER_THAN_EXISTS", JV.null), ("VERSION_UNK", JV.null), ("GL_EXT_GPU_SHADER_100", JV.null), ("GL_EXT_GPU_SHADER4", JV.null), ("glVersion", JV.null), ("glInstanceVersion", JV.null), ("glExtensionDrawTexture", (JV.bool false)), ("glThreedDrawTexture", (JV.bool false)), ("glExtensionGPUShader4", (JV.bool false)), ("glExtensionGPUShader100", (JV.bool false)), ("vertexBufferObjectSupport", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isInitialized_0", #[], false, m_isInitialized_0), 
        ("requireInitialization_0", #[], false, m_requireInitialization_0), 
        ("initCapabilities_1", #["GL10"], false, m_initCapabilities_1), 
        ("isExtension_1", #["OpenGLFeature"], false, m_isExtension_1), 
        ("isGlExtensionDrawTexture_0", #[], false, m_isGlExtensionDrawTexture_0), 
        ("isGlExtensionGPUShader100_0", #[], false, m_isGlExtensionGPUShader100_0), 
        ("isGlExtensionGPUShader4_0", #[], false, m_isGlExtensionGPUShader4_0), 
        ("getGlVersion_0", #[], false, m_getGlVersion_0), 
        ("getGlVersionString_0", #[], false, m_getGlVersionString_0), 
        ("getGlShaderVersion_0", #[], false, m_getGlShaderVersion_0), 
        ("isGlThreedDrawTexture_0", #[], false, m_isGlThreedDrawTexture_0), 
        ("getGlRenderer_0", #[], false, m_getGlRenderer_0), 
        ("isVertexBufferObjectSupport_0", #[], false, m_isVertexBufferObjectSupport_0), 
        ("isTextureSizeValid_1", #["int"], false, m_isTextureSizeValid_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLCapabilities


