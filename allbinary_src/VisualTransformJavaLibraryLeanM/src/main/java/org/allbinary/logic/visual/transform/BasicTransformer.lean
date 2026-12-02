-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTransformer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasicTransformer" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "streamUtil" (<- JR.callStatic "StreamUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setEncryptedTemplateFileAsInputStream_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_outputStream : JV := JV.null
    let mut l_inputStream : JV := JV.null
    try
        l_outputStream := (<- JR.new "ByteArrayOutputStream" #[])
        l_inputStream := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
        l_outputStream := (<- JR.call (<- JR.getField this "streamUtil") "get_3" #[l_inputStream, l_outputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        let mut l_abCrypt : JV := (<- JR.new "AbCrypt" #[(<- JR.getStatic "KeySpecFactory" "DESEDE"), (<- JR.call (<- JR.callStatic "AbKeys" "getInstance_0" #[]) "getKey_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.call l_file "getAbsolutePath_0" #[])])])
        let mut l_decrypted : JV := (<- JR.call l_abCrypt "decrypt_1" #[(<- JR.call l_outputStream "toByteArray_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.concat (JV.str "Decrypted Template: \n") (<- JR.new "String" #[l_decrypted])), this, (JV.str "setEncryptedTemplateFileAsInputStream(file)")])
            pure ()
        let _ := (<- JR.callInherited this "BasicTransformer" "setInputStream_1" #[(<- JR.new "ByteArrayInputStream" #[l_decrypted])])
        let _ := (<- JR.callInherited this "BasicTransformer" "setURIResolver_1" #[(<- JR.new "BasicUriResolver" #[(<- JR.getField (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")])])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Failed to get Encrypted File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " \nName:")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getName_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "setEncryptedTemplateFileAsInputStream()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    finally
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_outputStream])
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_inputStream])
        pure ()
    pure JV.null


def m_setEncryptedTemplateAsInputStream_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_outputStream : JV := JV.null
    let mut l_inputStream : JV := JV.null
    try
        l_outputStream := (<- JR.new "ByteArrayOutputStream" #[])
        l_inputStream := (<- JR.new "ByteArrayInputStream" #[(<- JR.call (<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplate_0" #[]) "getBytes_0" #[])])
        l_outputStream := (<- JR.call (<- JR.getField this "streamUtil") "get_3" #[l_inputStream, l_outputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        let mut l_abCrypt : JV := (<- JR.new "AbCrypt" #[(<- JR.getStatic "KeySpecFactory" "DESEDE"), (<- JR.call (<- JR.callStatic "AbKeys" "getInstance_0" #[]) "getKey_2" #[(<- JR.getField this "abeClientInformation"), (<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getName_0" #[])])])
        let mut l_decrypted : JV := (<- JR.call l_abCrypt "decrypt_1" #[(<- JR.call l_outputStream "toByteArray_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.concat (JV.str "Decrypted Template: \n") (<- JR.call l_decrypted "toString_0" #[])), this, (JV.str "setEncryptedTemplateAsInputStream()")])
            pure ()
        let _ := (<- JR.callInherited this "BasicTransformer" "setInputStream_1" #[(<- JR.new "ByteArrayInputStream" #[l_decrypted])])
        let _ := (<- JR.callInherited this "BasicTransformer" "setURIResolver_1" #[(<- JR.new "BasicUriResolver" #[(<- JR.getField (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")])])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "put_4" #[(<- JR.concat (JV.str "Failed to set with template: ") (<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplateFilePath_0" #[])), this, (JV.str "setEncryptedTemplateFileAsInputStream()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    finally
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_outputStream])
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_inputStream])
        pure ()
    pure JV.null


def m_setTemplateAsInputStream_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := JV.null
    let mut l_outputStream : JV := JV.null
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "log_0" #[]), this, (JV.str "setTemplateAsInputStream()")])
            pure ()
        let mut l_transformInfoTemplateData : JV := (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[])
        let mut l_pathUtil : JV := (<- JR.callStatic "PathUtil" "getInstance_0" #[])
        if JR.truth (<- JR.ne (<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplateFilePath_0" #[]) JV.null) then
            let mut l_extension : JV := (<- JR.call l_pathUtil "getExtensionWithAbPath_1" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplateFilePath_0" #[])])
            let mut l_filePath : JV := (<- JR.call l_pathUtil "getWithoutExtensionWithAbPath_1" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplateFilePath_0" #[])])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "log_0" #[]), this, (JV.str "setTemplateAsInputStream()")])
                pure ()
            if JR.truth (<- JR.eq (<- JR.call l_extension "compareTo_1" #[(<- JR.getField l_transformInfoTemplateData "UNCRYPTED_EXTENSION")]) (JV.int 0)) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_filePath])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoTemplateData "ENCRYPTED_EXTENSION")])
                let mut l_encFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "log_0" #[]), this, (JV.str "setTemplateAsInputStream()")])
                    pure ()
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
                    l_stringBuffer := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Encrypted Template File isFile=")])
                    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_encFile "isFile_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nEncTemplateFilePath: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_encFile "getPath_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "setTemplateAsInputStream()")])
                    pure ()
                if JR.truth (<- JR.call l_encFile "isFile_0" #[]) then
                    let _ := (<- JR.call this "setEncryptedTemplateFileAsInputStream_1" #[l_encFile])
                    return JV.null
                else
                    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplateFilePath_0" #[])])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "log_0" #[]), this, (JV.str "setTemplateAsInputStream()")])
                        pure ()
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.concat (JV.str "Template File isFile=") (<- JR.call l_file "isFile_0" #[])), this, (JV.str "setTemplateAsInputStream()")])
                        pure ()
                    if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                        l_inputStream := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
                        l_outputStream := (<- JR.new "ByteArrayOutputStream" #[])
                        l_outputStream := (<- JR.call (<- JR.getField this "streamUtil") "get_3" #[l_inputStream, l_outputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "putF_3" #[(<- JR.concat (JV.str "Template: ") (<- JR.call l_outputStream "toString_0" #[])), this, (JV.str "getTemplateAsInputStream()")])
                            pure ()
                        let _ := (<- JR.callInherited this "BasicTransformer" "setInputStream_1" #[(<- JR.new "ByteArrayInputStream" #[(<- JR.call l_outputStream "toByteArray_0" #[])])])
                        let _ := (<- JR.callInherited this "BasicTransformer" "setURIResolver_1" #[(<- JR.new "BasicUriResolver" #[(<- JR.getField l_transformInfoTemplateData "UNCRYPTED_EXTENSION")])])
                        return JV.null
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call l_extension "compareTo_1" #[(<- JR.getField l_transformInfoTemplateData "ENCRYPTED_EXTENSION")]) (JV.int 0)) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_filePath])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_transformInfoTemplateData "ENCRYPTED_EXTENSION")])
                    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
                    if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                        let _ := (<- JR.call this "setEncryptedTemplateFileAsInputStream_1" #[l_file])
                        pure ()
                    pure ()
                else
                    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "View Template File Type Is Not Recognized: ") (<- JR.call (<- JR.callInherited this "BasicTransformer" "getTransformInfoInterface_0" #[]) "getTemplateFilePath_0" #[]))])
            pure ()
        else
            let _ := (<- JR.call this "setEncryptedTemplateAsInputStream_0" #[])
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_BasicTransformer") "put_4" #[(JV.str "Failed to get Template Data"), this, (JV.str "setTemplateAsInputStream()"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    finally
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_outputStream])
        let _ := (<- JR.call (<- JR.getField this "streamUtil") "close_1" #[l_inputStream])
        pure ()
    throw (<- JR.new "Exception" #[(JV.str "Error setTemplateAsInputStream()")])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "AbTransformer" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    let _ := (<- JR.call this "setTemplateAsInputStream_0" #[])
    pure this

initialize JR.registerClass {
    name := "BasicTransformer",
    javaName := "org.allbinary.logic.visual.transform.BasicTransformer",
    super := "AbTransformer",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_BasicTransformer", JV.null), ("streamUtil", JV.null), ("abeClientInformation", JV.null)],
    statics := #[],
    methods := #[
        ("setEncryptedTemplateFileAsInputStream_1", #["AbFile"], false, m_setEncryptedTemplateFileAsInputStream_1), 
        ("setEncryptedTemplateAsInputStream_0", #[], false, m_setEncryptedTemplateAsInputStream_0), 
        ("setTemplateAsInputStream_0", #[], false, m_setTemplateAsInputStream_0), 
        ("jinit_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTransformer


