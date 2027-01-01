package org.unicef.security;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.net.InetSocketAddress;
import java.net.Socket;

public class FridaDetection {
    
    public static boolean isFridaPresent() {
        return checkFridaPort() ||
               checkFridaFiles() ||
               checkFridaThreads() ||
               checkFridaLibraries();
    }
    
    // Check 1: Frida server listens on port 27042 by default
    private static boolean checkFridaPort() {
        try {
            Socket s = new Socket();
            s.connect(new InetSocketAddress("127.0.0.1", 27042), 100);
            s.close();
            return true; // Port open = Frida server likely running
        } catch (Exception e) {
            return false;
        }
    }
    
    // Check 2: Frida files on filesystem
    private static boolean checkFridaFiles() {
        String[] fridaFiles = {
            "/data/local/tmp/frida-server",
            "/data/local/tmp/re.frida.server",
            "/sdcard/frida-server"
        };
        for (String path : fridaFiles) {
            if (new File(path).exists()) return true;
        }
        return false;
    }
    
    // Check 3: Frida threads in process
    private static boolean checkFridaThreads() {
        try {
            BufferedReader reader = new BufferedReader(
                new FileReader("/proc/self/task/" +
                               android.os.Process.myPid() + "/status")
            );
            // Look for gmain thread which Frida creates
            String line;
            while ((line = reader.readLine()) != null) {
                if (line.contains("gmain")) return true;
            }
        } catch (Exception ignored) {}
        return false;
    }
    
    // Check 4: Frida native libraries loaded
    private static boolean checkFridaLibraries() {
        try {
            BufferedReader reader = new BufferedReader(
                new FileReader("/proc/self/maps")
            );
            String line;
            while ((line = reader.readLine()) != null) {
                if (line.contains("frida") ||
                    line.contains("linjector")) {
                    return true;
                }
            }
        } catch (Exception ignored) {}
        return false;
    }
}