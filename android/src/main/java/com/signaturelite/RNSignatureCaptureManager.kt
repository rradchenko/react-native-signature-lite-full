package com.signaturelite

import com.facebook.react.uimanager.SimpleViewManager
import com.facebook.react.uimanager.ThemedReactContext
import com.facebook.react.uimanager.annotations.ReactProp
import com.facebook.react.bridge.Arguments
import com.facebook.react.bridge.ReactApplicationContext
import com.facebook.react.uimanager.events.RCTEventEmitter
import android.graphics.Color

class RNSignatureCaptureManager(private val reactContext: ReactApplicationContext) : SimpleViewManager<RNSignatureCaptureView>() {

    override fun getName() = "RNSignatureCapture"

    override fun createViewInstance(reactContext: ThemedReactContext): RNSignatureCaptureView {
        return RNSignatureCaptureView(reactContext)
    }

    @ReactProp(name = "strokeColor")
    fun setStrokeColor(view: RNSignatureCaptureView, colorString: String?) {
        if (colorString == null) return
        try {
            view.setStrokeColor(Color.parseColor(colorString))
        } catch (_: Throwable) {}
    }

    @ReactProp(name = "minStrokeWidth")
    fun setMinStrokeWidth(view: RNSignatureCaptureView, value: Double) {
        view.setStrokeWidth(value.toFloat())
    }

    @ReactProp(name = "backgroundColor")
    fun setBackgroundColorProp(view: RNSignatureCaptureView, colorString: String?) {
        if (colorString == null) return
        try {
            view.setCanvasBackgroundColor(Color.parseColor(colorString))
        } catch (_: Throwable) {}
    }

    override fun receiveCommand(view: RNSignatureCaptureView, commandId: String?, args: com.facebook.react.bridge.ReadableArray?) {
        when (commandId) {
            "save", "0" -> {
                val base64 = view.toBase64()
                val map = Arguments.createMap().apply {
                    putString("encoded", base64)
                    putInt("width", view.width)
                    putInt("height", view.height)
                }
                reactContext
                    .getJSModule(RCTEventEmitter::class.java)
                    .receiveEvent(view.id, "onSaveEvent", map)
            }
            "reset", "1" -> view.reset()
        }
    }

    override fun getExportedCustomDirectEventTypeConstants(): MutableMap<String, Any> {
        val map = mutableMapOf<String, Any>()
        map["onSaveEvent"] = mapOf("registrationName" to "onSaveEvent")
        map["onDragEvent"] = mapOf("registrationName" to "onDragEvent")
        return map
    }
}
