package org.unicef.eanmapp;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.app.DatePickerDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Base64;
import android.util.Log;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.multidex.MultiDex;
import androidx.multidex.MultiDexApplication;

import org.unicef.security.FridaDetection;
import org.unicef.utils.AES_CRYPT;
import org.unicef.utils.AppUtils;
//import org.unicef.utils.MyEncryptPreferences;
import org.unicef.eanmap.BuildConfig;

import java.io.IOException;
import java.net.URL;
import java.security.MessageDigest;
import java.security.cert.Certificate;
import java.security.cert.CertificateExpiredException;
import java.security.cert.CertificateNotYetValidException;
import java.security.cert.X509Certificate;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLPeerUnverifiedException;


public class GlobalVariable extends MultiDexApplication implements Application.ActivityLifecycleCallbacks {

    private static final String TAG = "GlobalVariable";

    // Native methods
    public static native void initializeShaPin();

    public static native String getShaPin();

    static {
        System.loadLibrary("library");
        System.loadLibrary("sqlcipher");
    }

    public static native String getX();

    public static native String getY();

    public static native String getKey();

    public static native String getCipherTransformation();

    public static native String getDbPass();

    public static native String getClientId();

    public static native String getClientSecret();

    public static native String getPdsBaseUrl();

    public static native String getBaseRchUrl();

    public static native String getEhospitalRchUrl();

    public static native String getPoshanRchUrl();

    public static native String getHashKey();

    public static native String getNapixUrl();

    public static native String getAuthUrl();

    public static native String getNationalWebserviceId();

    public static native String getNationalWebservicePwd();

    public static native String getAbhaWebserviceId();

    public static native String getAbhaWebservicePwd();

    public static native String getTempRchId();

    public static native String getBenefitId();

    public static native String getBenefitName();

    public static native String getDemoAuthUrl();

    public static native String getAlgoTransformation();

    public static native String getKeyStore();

    public static boolean isSyncManually = false;
    private String name;
    private String email;
    private int MAXIMUM;
    private String subcenter;
    private String village;
    private String asha;
    private String webserviceId;
    private String webservicePwd;

    private static GlobalVariable sInstance;

    public static GlobalVariable getInstance() {
        return sInstance;
    }

    public static Activity sActivity;

    public static Activity getCurrentActivity() {
        return sActivity;
    }

    @Override
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        MultiDex.install(this);
        sInstance = this;
    }

    @Override
    public void onCreate() {
        super.onCreate();
        checkSecurity();
        Log.e("TAG", "getHttpClient: SHA Pin global ");
        new Thread(() -> {
            try {
                // Perform network operation
                initializeShaPin();
            } catch (Exception e) {
                Log.d("Global variable", "operation failed: " + e);
            }
        }).start();

        // Uncomment for checking isDeviceRooted and isEmulator.
        if (!BuildConfig.DEBUG) {
            try {
                if (AppUtils.isDeviceRooted()) {
                    System.exit(0);
                }
            } catch (Exception e) {
                Log.d("Global variable", "operation failed: " + e);
            }

            try {
                if (AppUtils.isEmulator(getApplicationContext())) {
                    System.exit(0);
                }
            } catch (Exception e) {
                Log.d("Global variable", "operation failed: " + e);
            }
        }

        AES_CRYPT aes_crypt = null;
        try {
            aes_crypt = new AES_CRYPT();

        } catch (Exception e) {
            Log.d("Global variable", "operation failed: " + e);
        }
        registerActivityLifecycleCallbacks(this);
    }

    public static void setSyncManually(boolean isSyncManually1) {
        isSyncManually = isSyncManually1;
    }


    public DatePickerDialog.OnCancelListener clearDateField(final EditText editText) {
        return new DatePickerDialog.OnCancelListener() {
            @Override
            public void onCancel(DialogInterface dialogInterface) {
                if (editText != null)
                    editText.setText("");
            }
        };
    }


    public DatePickerDialog.OnCancelListener clearDateField(final TextView textView) {
        return new DatePickerDialog.OnCancelListener() {

            @Override
            public void onCancel(DialogInterface dialogInterface) {
                if (textView != null)
                    textView.setText("");
            }
        };
    }

    public String getName() {
        return name;
    }

    public void setName(String aName) {
        name = aName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String aEmail) {
        email = aEmail;
    }

    public int getMax() {
        return MAXIMUM;
    }

    public void setMax(int max) {
        MAXIMUM = max;
    }

    public String getSubcenter() {
        return subcenter;
    }

    public void setSubcenter(String asubcenter) {
        subcenter = asubcenter;
    }

    public String getVillage() {
        return village;
    }

    public void setVillage(String avillage) {
        village = avillage;
    }

    public String getAsha() {
        return asha;
    }

    public void setAsha(String _asha) {
        asha = _asha;
    }

    public String getWebserviceId() {
        return webserviceId;
    }

    public void setWebserviceId(String webserviceId) {
        this.webserviceId = webserviceId;
    }

    public String getWebservicePwd() {
        return webservicePwd;
    }

    public void setWebservicePwd(String webservicePasswo) {
        this.webservicePwd = webservicePasswo;
    }

    public void checkSecurity() {
        if (FridaDetection.isFridaPresent()) {
            Toast.makeText(this, "Security violation detected. The app will not work on this device.", Toast.LENGTH_SHORT).show();
            // आपकी Security Policy के अनुसार action लें
        }
    }

    @Override
    public void onActivityCreated(@NonNull Activity activity, @Nullable Bundle bundle) {
        sActivity = activity;
    }

    @Override
    public void onActivityStarted(@NonNull Activity activity) {

    }

    @Override
    public void onActivityResumed(@NonNull Activity activity) {

        if (!BuildConfig.DEBUG && Settings.Secure.getInt(this.getContentResolver(), Settings.Global.DEVELOPMENT_SETTINGS_ENABLED, 0) == 1) {
//            AppUtils.showDevModeStatusDialog(activity, getResources().getString(R.string.warning_msg), 1);
        }
    }

    @Override
    public void onActivityPaused(@NonNull Activity activity) {

    }

    @Override
    public void onActivityStopped(@NonNull Activity activity) {

    }

    @Override
    public void onActivitySaveInstanceState(@NonNull Activity activity, @NonNull Bundle bundle) {

    }

    @Override
    public void onActivityDestroyed(@NonNull Activity activity) {

    }

    private static final ExecutorService executor = Executors.newSingleThreadExecutor();
    private static final Handler handler = new Handler(Looper.getMainLooper());

    public interface Sha256PinCallback {
        void onResult(String shaPin);
    }

    public static void getSha256PinAsync(Sha256PinCallback callback) {
        executor.execute(() -> {
            // Perform your blocking operation here
            String sha256Pin = getSha256Pin(); // Replace with your actual logic
            // Return the result on the main thread
            handler.post(() -> callback.onResult(sha256Pin));
        });
    }

    public static String getSha256Pin() {
        try {
            URL url = new URL(GlobalVariable.getAuthUrl());
            HttpsURLConnection connection = (HttpsURLConnection) url.openConnection();
            connection.connect();

            Certificate[] certificates = connection.getServerCertificates();
            X509Certificate cert = (X509Certificate) certificates[0];

            PrintLogClass.printLogD("CERT", "---- Certificate Info ----");
            PrintLogClass.printLogD("CERT", "Subject: " + cert.getSubjectDN());
            PrintLogClass.printLogD("CERT", "Issuer: " + cert.getIssuerDN());
            PrintLogClass.printLogD("CERT", "Serial Number: " + cert.getSerialNumber());
            PrintLogClass.printLogD("CERT", "Valid From: " + cert.getNotBefore());
            PrintLogClass.printLogD("CERT", "Valid Until: " + cert.getNotAfter());
            PrintLogClass.printLogD("CERT", "Public Key Algorithm: " + cert.getPublicKey().getAlgorithm());
            PrintLogClass.printLogD("CERT", "Signature Algorithm: " + cert.getSigAlgName());

            try {
                cert.checkValidity();
                PrintLogClass.printLogI("CERT", "✅ Certificate is valid.");
            } catch (CertificateExpiredException | CertificateNotYetValidException e) {
                PrintLogClass.printLogE("CERT", "❌ Certificate is NOT valid: " + e.getMessage());
                return null; // 🔁 FIX: don't return error string
            }

            byte[] publicKeyBytes = cert.getPublicKey().getEncoded();
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] sha256 = digest.digest(publicKeyBytes);
            String base64 = Base64.encodeToString(sha256, Base64.NO_WRAP);
            String pin = "sha256/" + base64;

            PrintLogClass.printLogI("CERT", "🔐 Certificate Pin: " + pin);
            return pin;

        } catch (SSLPeerUnverifiedException e) {
            PrintLogClass.printLogE("CERT", "❌ SSL Peer could not be verified: " + e.getMessage());
            return null;
        } catch (IOException e) {
            PrintLogClass.printLogE("CERT", "❌ Connection error: " + e.getMessage());
            return null;
        } catch (Exception e) {
            PrintLogClass.printLogE("CERT", "❌ General error: " + e.getMessage());
            return null;
        }
    }
}