package com.demirgamesstudio.yassinyali;

import android.app.Activity;
import android.content.Context;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import com.google.android.play.agesignals.AgeSignalsAccessRequest;
import com.google.android.play.agesignals.AgeSignalsManager;
import com.google.android.play.agesignals.AgeSignalsManagerFactory;
import com.google.android.play.agesignals.AgeSignalsRequest;
import com.google.android.play.agesignals.ApplicableAgeFeaturesRequest;
import com.google.android.play.agesignals.model.AgeSignalsStatus;
import com.google.android.play.agesignals.model.ApplicableAgeFeature;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/** Play Age Signals köprüsü. Hangi çağrının ne zaman yapılacağına Dart tarafı karar verir. */
public final class YasSinyaliPlugin
        implements FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler {

    private MethodChannel channel;
    private Context context;
    @Nullable private Activity activity;

    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding binding) {
        context = binding.getApplicationContext();
        channel = new MethodChannel(binding.getBinaryMessenger(), "dgs/yas_sinyali");
        channel.setMethodCallHandler(this);
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        channel.setMethodCallHandler(null);
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull MethodChannel.Result result) {
        try {
            AgeSignalsManager manager = AgeSignalsManagerFactory.create(context);
            switch (call.method) {
                case "zorunluMu":
                    manager.getApplicableAgeFeatures(ApplicableAgeFeaturesRequest.builder().build())
                            .addOnSuccessListener(r -> result.success(
                                    r.features().contains(ApplicableAgeFeature.MANDATORY_SHARING)))
                            .addOnFailureListener(e -> fail(result, e));
                    break;
                case "erisim":
                    if (activity == null) {
                        result.error("ekran_yok", null, null);
                        return;
                    }
                    manager.requestAgeSignalsAccess(
                                    AgeSignalsAccessRequest.builder().setActivity(activity).build())
                            .addOnSuccessListener(r -> result.success(statusName(r.ageSignalsStatus())))
                            .addOnFailureListener(e -> fail(result, e));
                    break;
                case "aralik":
                    manager.checkAgeSignals(AgeSignalsRequest.builder().build())
                            .addOnSuccessListener(r -> {
                                // Yalnız yaş aralığı aktarılır; installId ve diğer alanlar alınmaz.
                                Map<String, Object> out = new HashMap<>();
                                out.put("alt", r.ageLower());
                                out.put("ust", r.ageUpper());
                                result.success(out);
                            })
                            .addOnFailureListener(e -> fail(result, e));
                    break;
                default:
                    result.notImplemented();
            }
        } catch (RuntimeException e) {
            fail(result, e);
        }
    }

    private static String statusName(Object status) {
        if (Objects.equals(status, AgeSignalsStatus.SHARED)) return "paylasildi";
        if (Objects.equals(status, AgeSignalsStatus.NOT_SHARED)) return "paylasilmadi";
        if (Objects.equals(status, AgeSignalsStatus.VERIFICATION_REQUIRED)) return "dogrulama_gerekli";
        return "bilinmiyor";
    }

    /** Hata metni kişisel bilgi içerebilir; yalnız hata türü aktarılır. */
    private static void fail(MethodChannel.Result result, Exception e) {
        result.error("play_hatasi", e.getClass().getSimpleName(), null);
    }

    @Override
    public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
        activity = binding.getActivity();
    }

    @Override
    public void onDetachedFromActivityForConfigChanges() {
        activity = null;
    }

    @Override
    public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {
        activity = binding.getActivity();
    }

    @Override
    public void onDetachedFromActivity() {
        activity = null;
    }
}
