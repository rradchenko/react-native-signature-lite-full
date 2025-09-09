package com.signaturelite

import android.content.Context
import android.graphics.*
import android.util.AttributeSet
import android.view.MotionEvent
import android.view.View
import java.io.ByteArrayOutputStream
import android.util.Base64

class RNSignatureCaptureView(context: Context, attrs: AttributeSet? = null) : View(context, attrs) {
    private val drawPath = Path()
    private val drawPaint = Paint().apply {
        isAntiAlias = true
        color = Color.BLACK
        style = Paint.Style.STROKE
        strokeJoin = Paint.Join.ROUND
        strokeCap = Paint.Cap.ROUND
        strokeWidth = 6f
    }
    private var bgColor: Int = Color.WHITE

    override fun onDraw(canvas: Canvas) {
        canvas.drawColor(bgColor)
        canvas.drawPath(drawPath, drawPaint)
    }

    override fun onTouchEvent(event: MotionEvent): Boolean {
        val x = event.x
        val y = event.y
        when (event.action) {
            MotionEvent.ACTION_DOWN -> drawPath.moveTo(x, y)
            MotionEvent.ACTION_MOVE -> drawPath.lineTo(x, y)
        }
        invalidate()
        return true
    }

    fun setStrokeColor(color: Int) {
        drawPaint.color = color
        invalidate()
    }

    fun setStrokeWidth(width: Float) {
        drawPaint.strokeWidth = width
        invalidate()
    }

    fun setCanvasBackgroundColor(color: Int) {
        bgColor = color
        invalidate()
    }

    fun reset() {
        drawPath.reset()
        invalidate()
    }

    fun toBase64(): String {
        if (width <= 0 || height <= 0) return ""
        val bmp = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        draw(c)
        val stream = ByteArrayOutputStream()
        bmp.compress(Bitmap.CompressFormat.PNG, 100, stream)
        return Base64.encodeToString(stream.toByteArray(), Base64.NO_WRAP)
    }
}
