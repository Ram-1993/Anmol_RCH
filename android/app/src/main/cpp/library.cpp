#include <jni.h>
#include <string>
#include <mutex>
//#include <android/log.h>


// Global variables for caching SHA pin
std::string cachedShaPin;
std::mutex shaPinMutex;

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getX(
        JNIEnv *env,
        jclass clazz) {
//    std::string key = "e7e541b520cac81e20f90c22eab20256";      // For Production
   std::string key = "cf26f99daa26566f1c0dce9a1291a487";      // For Stagging
    return env->NewStringUTF(key.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getY(

        JNIEnv *env,
        jclass clazz) {
//  std::string hello = "75081e0f49119835c738bf987f758017";      // For Production
  std::string hello = "d202d52ff6ca1e3ac4fd9c566e3813fa";      // For Stagging
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getKey(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "Hello$$$###";
    return env->NewStringUTF(hello.c_str());
}


extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getCipherTransformation(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "AES/CBC/PKCS5Padding";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getAlgoTransformation(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "AES/GCM/NoPadding";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getKeyStore(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "AndroidKeyStore";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getDbPass(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "tjh951I9kFCbxxbY";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getClientId(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "HTH48F54D";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getClientSecret(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "462f4fg43f5a3871b5d6";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getPdsBaseUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://kutumba.karnataka.gov.in/";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getBaseRchUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://rchrpt.nhm.gov.in/qb_rel_2/";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getEhospitalRchUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://api.rch.gov.in/";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getPoshanRchUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://beneficiaryapi.poshantracker.in/";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getAuthUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://delhigw.napix.gov.in/";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getNapixUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://delhigw.napix.gov.in/nic/rch/";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getHashKey(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "@W!$I8o8*UnWNsasysSQ#";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getNationalWebserviceId(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "HP-MSNATTRCH";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getNationalWebservicePwd(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "2pLSOI4otUhEQYN1Lrj9wQ==";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getAbhaWebserviceId(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "RCHNdhm";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getAbhaWebservicePwd(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "Vyc4XgWOqg0cf71vS8yFuw==";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getTempRchId(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "XXXXXXXXXXXX";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getBenefitId(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getBenefitName(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "RCH";
    return env->NewStringUTF(hello.c_str());
}

extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getDemoAuthUrl(
        JNIEnv *env,
        jclass clazz) {
    std::string hello = "https://api.rch.gov.in/rchstaging/v1/";
    return env->NewStringUTF(hello.c_str());
}


// Function to fetch and cache the SHA pin from the Java class
extern "C" JNIEXPORT void JNICALL
Java_org_unicef_eanmapp_GlobalVariable_initializeShaPin(JNIEnv *env, jclass globalVariableClass) {
    std::lock_guard<std::mutex> lock(shaPinMutex);

    if (cachedShaPin.empty()) {
        // Get the static method ID for `getSha256Pin` in GlobalVariable
        jmethodID getShaPinMethod = env->GetStaticMethodID(globalVariableClass,
                                                           "getSha256Pin",  // Java method name
                                                           "()Ljava/lang/String;" // Signature of the method
        );

        if (getShaPinMethod == nullptr) {
//            LOGD("Failed to find method getSha256Pin");
            return;
        }

        // Call the static method to get the SHA pin
        jstring shaPinJava = (jstring) env->CallStaticObjectMethod(globalVariableClass,getShaPinMethod);
        if (shaPinJava == nullptr) {
//            LOGD("getSha256Pin returned null");
            return;
        }

        // Convert the jstring to a std::string
        const char *shaPinChars = env->GetStringUTFChars(shaPinJava, nullptr);
        cachedShaPin = shaPinChars;
        env->ReleaseStringUTFChars(shaPinJava, shaPinChars);

//        LOGD("SHA Pin initialized: %s", cachedShaPin.c_str());
    } else {
//        LOGD("SHA Pin already initialized: %s", cachedShaPin.c_str());
    }
}

// JNI method to retrieve the cached SHA pin
extern "C" JNIEXPORT jstring JNICALL
Java_org_unicef_eanmapp_GlobalVariable_getShaPin(JNIEnv *env, jclass globalVariableClass) {
    std::lock_guard<std::mutex> lock(shaPinMutex);

    if (cachedShaPin.empty()) {
//        LOGD("SHA Pin is not initialized yet");
        return nullptr;
    }

    // Return the cached SHA pin
    return env->NewStringUTF(cachedShaPin.c_str());
}





