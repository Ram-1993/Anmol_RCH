package org.unicef.eanmapp;

import android.util.Log;
import org.unicef.eanmap.BuildConfig;
public class PrintLogClass {

    public static void printLogI(String tag, String msg){
        if (BuildConfig.DEBUG){
            Log.i(tag, msg);
        }
    }

    public static void printLogD(String tag, String msg){
        if (BuildConfig.DEBUG){
            Log.d(tag, msg);
        }
    }

    public static void printLogE(String tag, String msg){
        if (BuildConfig.DEBUG){
            Log.e(tag, msg);
        }
    }

    public static void printLogW(String tag, String msg){
        if (BuildConfig.DEBUG){
            Log.w(tag, msg);
        }
    }

    public static void printLogV(String tag, String msg){
        if (BuildConfig.DEBUG){
            Log.v(tag, msg);
        }
    }


}