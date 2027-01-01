package org.unicef.eanmap

import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.unicef.eanmapp.GlobalVariable

object NativeConfigBridge {

    private const val CHANNEL =
        "org.unicef.eanmap/native_config"

    fun register(flutterEngine: FlutterEngine) {

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            try {
                when (call.method) {

                    "getX" ->
                        result.success(GlobalVariable.getX())

                    "getY" ->
                        result.success(GlobalVariable.getY())

                    "getCipherTransformation" ->
                        result.success(
                            GlobalVariable.getCipherTransformation()
                        )

                    "getAlgoTransformation" ->
                        result.success(
                            GlobalVariable.getAlgoTransformation()
                        )

                    "getPdsBaseUrl" ->
                        result.success(GlobalVariable.getPdsBaseUrl())

                    "getBaseRchUrl" ->
                        result.success(GlobalVariable.getBaseRchUrl())

                    "getEhospitalRchUrl" ->
                        result.success(
                            GlobalVariable.getEhospitalRchUrl()
                        )

                    "getPoshanRchUrl" ->
                        result.success(GlobalVariable.getPoshanRchUrl())

                    "getNapixUrl" ->
                        result.success(GlobalVariable.getNapixUrl())

                    "getAuthUrl" ->
                        result.success(GlobalVariable.getAuthUrl())

                    "getBenefitId" ->
                        result.success(GlobalVariable.getBenefitId())

                    "getBenefitName" ->
                        result.success(GlobalVariable.getBenefitName())

                    // Calculate the pin asynchronously.
                    "getSha256Pin" -> {
                        GlobalVariable.getSha256PinAsync { pin ->
                            result.success(pin)
                        }
                    }

                    // Return the already cached native pin.
                    "getShaPin" ->
                        result.success(GlobalVariable.getShaPin())

                    else ->
                        result.notImplemented()
                }

            } catch (e: Exception) {
                result.error(
                    "NATIVE_ERROR",
                    "Unable to execute native method: ${call.method}",
                    null
                )
            }
        }
    }
}