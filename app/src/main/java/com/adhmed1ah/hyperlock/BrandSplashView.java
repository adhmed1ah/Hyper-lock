package com.adhmed1ah.hyperlock;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.view.View;

public final class BrandSplashView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    public BrandSplashView(Context context) {
        super(context);
        setLayerType(View.LAYER_TYPE_SOFTWARE, null);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float width = getWidth();
        float height = getHeight();
        drawBackground(canvas, width, height);

        float tileSize = Math.min(width * .43f, height * .205f);
        float centerX = width * .50f;
        float centerY = height * .425f;
        drawBrandMark(canvas, centerX, centerY, tileSize);
        drawBrandName(canvas, centerX, centerY, tileSize, height);
    }

    private void drawBackground(Canvas canvas, float width, float height) {
        paint.setShader(new LinearGradient(0, 0, width, height,
                Color.rgb(249, 249, 255), Color.rgb(228, 232, 255),
                Shader.TileMode.CLAMP));
        canvas.drawRect(0, 0, width, height, paint);
        paint.setShader(null);

        Path topWave = new Path();
        topWave.moveTo(0, 0);
        topWave.lineTo(width * .59f, 0);
        topWave.cubicTo(width * .51f, height * .19f,
                width * .43f, height * .19f, width * .25f, height * .22f);
        topWave.cubicTo(width * .10f, height * .25f,
                width * .02f, height * .29f, 0, height * .34f);
        topWave.close();
        paint.setShader(new LinearGradient(0, 0, width * .58f, height * .36f,
                new int[]{Color.rgb(125, 61, 249), Color.rgb(76, 80, 255),
                        Color.rgb(64, 190, 255)},
                null, Shader.TileMode.CLAMP));
        canvas.drawPath(topWave, paint);
        paint.setShader(null);

        Path topFold = new Path();
        topFold.moveTo(width * .59f, 0);
        topFold.cubicTo(width * .53f, height * .18f,
                width * .40f, height * .20f, width * .24f, height * .23f);
        topFold.cubicTo(width * .10f, height * .26f,
                width * .02f, height * .30f, 0, height * .34f);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(dp(2));
        paint.setColor(Color.argb(150, 255, 255, 255));
        canvas.drawPath(topFold, paint);
        paint.setStyle(Paint.Style.FILL);

        Path lowerWave = new Path();
        lowerWave.moveTo(width, height * .64f);
        lowerWave.cubicTo(width * .88f, height * .73f,
                width * .78f, height * .75f, width * .66f, height * .80f);
        lowerWave.cubicTo(width * .46f, height * .86f,
                width * .30f, height * .88f, width * .17f, height);
        lowerWave.lineTo(width, height);
        lowerWave.close();
        paint.setShader(new LinearGradient(width * .85f, height * .72f,
                width * .32f, height,
                new int[]{Color.rgb(89, 205, 255), Color.rgb(81, 92, 250),
                        Color.rgb(165, 100, 255)},
                null, Shader.TileMode.CLAMP));
        canvas.drawPath(lowerWave, paint);
        paint.setShader(null);

        Path lowerFold = new Path();
        lowerFold.moveTo(width, height * .63f);
        lowerFold.cubicTo(width * .85f, height * .75f,
                width * .83f, height * .84f, width * .71f, height);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(dp(2));
        paint.setColor(Color.argb(210, 255, 255, 255));
        canvas.drawPath(lowerFold, paint);
        paint.setStyle(Paint.Style.FILL);

        Path paleRidge = new Path();
        paleRidge.moveTo(0, height * .75f);
        paleRidge.cubicTo(width * .27f, height * .65f,
                width * .50f, height * .83f, width, height * .73f);
        paleRidge.lineTo(width, height * .84f);
        paleRidge.cubicTo(width * .56f, height * .93f,
                width * .32f, height * .72f, 0, height * .88f);
        paleRidge.close();
        paint.setColor(Color.argb(70, 255, 255, 255));
        canvas.drawPath(paleRidge, paint);
    }

    private void drawBrandMark(Canvas canvas, float centerX, float centerY, float size) {
        RectF tile = new RectF(centerX - size * .48f, centerY - size * .48f,
                centerX + size * .48f, centerY + size * .48f);
        paint.setShadowLayer(dp(22), 0, dp(12), Color.argb(65, 56, 61, 186));
        paint.setShader(new LinearGradient(tile.left, tile.top, tile.right, tile.bottom,
                new int[]{Color.rgb(151, 34, 255), Color.rgb(75, 58, 249),
                        Color.rgb(0, 163, 246)},
                null, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(tile, size * .28f, size * .28f, paint);
        paint.clearShadowLayer();
        paint.setShader(null);

        RectF shackle = new RectF(centerX - size * .20f, centerY - size * .30f,
                centerX + size * .20f, centerY + size * .06f);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(size * .075f);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setColor(Color.rgb(248, 249, 255));
        canvas.drawArc(shackle, 180, 180, false, paint);
        paint.setStyle(Paint.Style.FILL);

        RectF lock = new RectF(centerX - size * .27f, centerY - size * .02f,
                centerX + size * .27f, centerY + size * .35f);
        paint.setShader(new LinearGradient(lock.left, lock.top, lock.right, lock.bottom,
                Color.rgb(255, 255, 255), Color.rgb(194, 205, 255),
                Shader.TileMode.CLAMP));
        canvas.drawRoundRect(lock, size * .09f, size * .09f, paint);
        paint.setShader(null);

        paint.setColor(Color.rgb(48, 47, 225));
        canvas.drawCircle(centerX, centerY + size * .12f, size * .065f, paint);
        RectF keyStem = new RectF(centerX - size * .026f, centerY + size * .14f,
                centerX + size * .026f, centerY + size * .24f);
        canvas.drawRoundRect(keyStem, size * .025f, size * .025f, paint);

        RectF orbit = new RectF(centerX - size * .60f, centerY - size * .04f,
                centerX + size * .60f, centerY + size * .43f);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(size * .06f);
        paint.setShader(new LinearGradient(orbit.left, orbit.bottom,
                orbit.right, orbit.top,
                new int[]{Color.rgb(151, 53, 255), Color.rgb(38, 163, 255),
                        Color.rgb(52, 220, 247)},
                null, Shader.TileMode.CLAMP));
        canvas.save();
        canvas.rotate(-23, centerX, centerY + size * .19f);
        canvas.drawOval(orbit, paint);
        canvas.restore();
        paint.setStyle(Paint.Style.FILL);
        paint.setShader(null);

        drawSparkle(canvas, centerX + size * .67f, centerY - size * .36f,
                size * .12f, Color.rgb(57, 48, 240));
    }

    private void drawBrandName(Canvas canvas, float centerX, float centerY,
                               float size, float height) {
        float titleBaseline = centerY + size * .83f;
        paint.setTypeface(Typeface.create("sans-serif-black", Typeface.NORMAL));
        paint.setTextSize(Math.min(dp(45), getWidth() * .105f));
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setColor(Color.rgb(20, 25, 43));
        String first = "Hyper ";
        float firstWidth = paint.measureText(first);
        float secondWidth = paint.measureText("Lock");
        float start = centerX - (firstWidth + secondWidth) / 2f;
        paint.setTextAlign(Paint.Align.LEFT);
        canvas.drawText(first, start, titleBaseline, paint);
        paint.setShader(new LinearGradient(start + firstWidth, titleBaseline - dp(38),
                start + firstWidth + secondWidth, titleBaseline,
                Color.rgb(118, 45, 249), Color.rgb(43, 74, 240),
                Shader.TileMode.CLAMP));
        canvas.drawText("Lock", start + firstWidth, titleBaseline, paint);
        paint.setShader(null);

        paint.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(Math.min(dp(17), getWidth() * .043f));
        paint.setColor(Color.rgb(98, 104, 132));
        canvas.drawText("Customize More  •  Feel Better",
                centerX, titleBaseline + dp(38), paint);
    }

    private void drawSparkle(Canvas canvas, float centerX, float centerY,
                             float radius, int color) {
        Path sparkle = new Path();
        sparkle.moveTo(centerX, centerY - radius);
        sparkle.cubicTo(centerX + radius * .10f, centerY - radius * .20f,
                centerX + radius * .20f, centerY - radius * .10f,
                centerX + radius, centerY);
        sparkle.cubicTo(centerX + radius * .20f, centerY + radius * .10f,
                centerX + radius * .10f, centerY + radius * .20f,
                centerX, centerY + radius);
        sparkle.cubicTo(centerX - radius * .10f, centerY + radius * .20f,
                centerX - radius * .20f, centerY + radius * .10f,
                centerX - radius, centerY);
        sparkle.cubicTo(centerX - radius * .20f, centerY - radius * .10f,
                centerX - radius * .10f, centerY - radius * .20f,
                centerX, centerY - radius);
        paint.setColor(color);
        canvas.drawPath(sparkle, paint);
    }

    private float dp(float value) {
        return value * getResources().getDisplayMetrics().density;
    }
}
