package com.adhmed1ah.hyperlock;

import android.os.RemoteException;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

public final class SystemSettingsService extends ISystemSettingsService.Stub {
    @Override
    public String setClockFormat(String format) throws RemoteException {
        if (!"auto".equals(format) && !"12".equals(format) && !"24".equals(format)) {
            throw new RemoteException("Unsupported clock format");
        }

        List<String> command = new ArrayList<>();
        command.add("/system/bin/settings");
        if ("auto".equals(format)) {
            command.add("delete");
        } else {
            command.add("put");
        }
        command.add("system");
        command.add("time_12_24");
        if (!"auto".equals(format)) {
            command.add(format);
        }

        try {
            Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
            StringBuilder output = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(
                    process.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    if (!line.isEmpty()) {
                        output.append(line).append('\n');
                    }
                }
            }
            int exitCode = process.waitFor();
            if (exitCode == 0) {
                return "تم تحديث تنسيق الساعة على النظام.";
            }
            return "لم يقبل النظام تغيير الساعة: "
                    + (output.length() == 0 ? "رمز الخطأ " + exitCode : output.toString().trim());
        } catch (IOException exception) {
            throw new RemoteException("Unable to run Android settings command: "
                    + exception.getMessage());
        } catch (InterruptedException exception) {
            Thread.currentThread().interrupt();
            throw new RemoteException("Clock format change was interrupted");
        }
    }

    @Override
    public void destroy() {
        System.exit(0);
    }
}
