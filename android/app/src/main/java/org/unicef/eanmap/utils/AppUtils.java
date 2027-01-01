package org.unicef.utils;

import android.annotation.SuppressLint;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;

import org.unicef.eanmapp.GlobalVariable;
import org.unicef.eanmap.BuildConfig;

public class AppUtils {


    public static boolean isOnline(Context context) {
        ConnectivityManager cm = (ConnectivityManager) context.getSystemService(Context.CONNECTIVITY_SERVICE);
        NetworkInfo netInfo = cm.getActiveNetworkInfo();
        return netInfo != null && netInfo.isConnected();
    }


    public static String getDatabaseSecret(Context context) {
        return GlobalVariable.getDbPass();

    }

    // Rooted device
    public static boolean isDeviceRooted() {
        return checkRootMethod1() || checkRootMethod2() || checkRootMethod3();
    }

    private static boolean checkRootMethod1() {
        String buildTags = Build.TAGS;
        return buildTags != null && buildTags.contains("test-keys");
    }

    private static boolean checkRootMethod2() {
        String[] paths = {"/system/app/Superuser.apk", "/sbin/su", "/system/bin/su", "/system/xbin/su", "/data/local/xbin/su", "/data/local/bin/su", "/system/sd/xbin/su",
                "/system/bin/failsafe/su", "/data/local/su", "/su/bin/su"};
        for (String path : paths) {
            if (new File(path).exists()) return true;
        }
        return false;
    }

    private static boolean checkRootMethod3() {
        Process process = null;
        try {
            process = Runtime.getRuntime().exec(new String[]{"/system/xbin/which", "su"});
            BufferedReader in = new BufferedReader(new InputStreamReader(process.getInputStream()));
            return in.readLine() != null;
        } catch (Throwable t) {
            return false;
        } finally {
            if (process != null) process.destroy();
        }
    }

    public Boolean isDeviceRootedNew(Context context) {
        boolean isRooted = isrooted1() || isrooted2();
        return isRooted;
    }

    private boolean isrooted1() {

        File file = new File("/system/app/Superuser.apk");
        return file.exists();
    }

    // try executing commands
    private boolean isrooted2() {
        return canExecuteCommand("/system/xbin/which su")
                || canExecuteCommand("/system/bin/which su")
                || canExecuteCommand("which su");
    }

    private static boolean canExecuteCommand(String command) {
        boolean executedSuccesfully;
        try {
            Runtime.getRuntime().exec(command);
            executedSuccesfully = true;
        } catch (Exception e) {
            executedSuccesfully = false;
        }

        return executedSuccesfully;
    }



    public static boolean isEmulator(Context context) {
        String radioVersion = Build.getRadioVersion();

        return Build.FINGERPRINT.startsWith("generic")
                || Build.FINGERPRINT.startsWith("unknown")
                || Build.MODEL.contains("google_sdk")
                || Build.MODEL.contains("Emulator")
                || Build.MODEL.contains("Android SDK built for x86")
                || Build.MANUFACTURER.contains("Genymotion")
                || (Build.BRAND.startsWith("generic") && Build.DEVICE.startsWith("generic"))
                || "google_sdk".equalsIgnoreCase(Build.PRODUCT)
                || Build.MODEL.toLowerCase().contains("droid4x")
                || Build.HARDWARE.toLowerCase().contains("nox")
                || Build.HARDWARE.equalsIgnoreCase("goldfish")
                || Build.HARDWARE.equalsIgnoreCase("vbox86")
                || Build.PRODUCT.contains("sdk")
                || Build.PRODUCT.contains("google_sdk")
                || Build.PRODUCT.contains("sdk_x86")
                || Build.PRODUCT.contains("vbox86")
                || Build.HARDWARE.equals("ranchu")
                || TextUtils.isEmpty(radioVersion)
                //bluestacks
//                || ("QC_Reference_Phone".equalsIgnoreCase(Build.BOARD) && !("Xiaomi".equalsIgnoreCase(Build.MANUFACTURER) || "Lenovo".equalsIgnoreCase(Build.MANUFACTURER)))
                //bluestacks
                || Build.PRODUCT.toLowerCase().contains("nox")
                || Build.BOARD.toLowerCase().contains("nox")
                /*|| (androidId == null || androidId.equals("9774D56D682E549C"))*/;
    }

    static boolean checkEmulator(Context context) {
        try {
            String buildDetails = (Build.FINGERPRINT + Build.DEVICE + Build.MODEL + Build.BRAND + Build.PRODUCT + Build.MANUFACTURER + Build.HARDWARE).toLowerCase();

            if (buildDetails.contains("generic")
                    || buildDetails.contains("unknown")
                    || buildDetails.contains("emulator")
                    || buildDetails.contains("sdk")
                    || buildDetails.contains("genymotion")
                    || buildDetails.contains("x86") // this includes vbox86
                    || buildDetails.contains("goldfish")
                    || buildDetails.contains("test-keys"))
                return true;
        } catch (Throwable t) {/*Logger.catchedError(t);*/}

        try {
            TelephonyManager tm = (TelephonyManager) context.getSystemService(Context.TELEPHONY_SERVICE);
            String non = tm.getNetworkOperatorName().toLowerCase();
            if (non.equals("android"))
                return true;
        } catch (Throwable t) {
            /*Logger.catchedError(t);*/
        }

        try {
            if (new File("/init.goldfish.rc").exists())
                return true;
        } catch (Throwable t) {/*Logger.catchedError(t);*/}

        return false;
    }

}



/*
Steps to remove SSL Pinning from ANMOL App:->>>

AndroidManifest.xml:-
Remove below line from application tag from AndroidManifest.xml file for APK Audit purpose only (here we are removing SSL Pinning), otherwise add it below in application tag.
android:networkSecurityConfig="@xml/network_security_config"

ApiClient:-
client(getHttpClient(1))         	// Uncomment for SSL Pinning Activation
client(getUnsafeOkHttpClient())    	// Uncomment for SSL Pinning Deactivation
getUnsafeOkHttpClient()				// In this method, SSL is changed to TLS for SSL Pinning Deactivation

GlobalVariable:-
// Uncomment for checking isDeviceRooted and isEmulator.

AppUtils:- Uncomment AppUtils class's method setData() wherever used in project.            //AppUtils.setData();
*/
