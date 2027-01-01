package com.adhmed1ah.hyperlock;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;

public final class CatalogPreviewView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final String title;
    private final int accent;

    public CatalogPreviewView(Context context, String title, int accent) {
        super(context);
        this.title = title;
        this.accent = accent;
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int width = MeasureSpec.getSize(widthMeasureSpec);
        int height = Math.round(240 * getResources().getDisplayMetrics().density);
        setMeasuredDimension(width, height);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float w = getWidth();
        float h = getHeight();
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.rgb(25, 27, 38));
        canvas.drawRoundRect(new RectF(0, 0, w, h), dp(24), dp(24), paint);

        if (title.contains("Lock") || "LockStar".equals(title) || "ClockFace".equals(title)) {
            drawLockPreview(canvas, w, h);
        } else if ("QuickStar".equals(title) || "NavStar".equals(title)) {
            drawQuickPreview(canvas, w, h);
        } else if ("Routines+".equals(title) || "Nice Catch".equals(title)) {
            drawRoutinePreview(canvas, w, h);
        } else if ("NotiStar".equals(title) || title.contains("Guardians")) {
            drawNotificationPreview(canvas, w, h);
        } else if ("RegiStar".equals(title) || "Theme Park".equals(title)) {
            drawThemePreview(canvas, w, h);
        } else if (title.contains("Lighting")) {
            drawLightingPreview(canvas, w, h);
        } else if (title.contains("Booster")) {
            drawBoosterPreview(canvas, w, h);
        } else if (title.contains("Battery")) {
            drawBatteryPreview(canvas, w, h);
        } else if (title.contains("Thermal")) {
            drawThermalPreview(canvas, w, h);
        } else if (title.contains("Memory")) {
            drawMemoryPreview(canvas, w, h);
        } else if (title.contains("Media")) {
            drawMediaPreview(canvas, w, h);
        } else if ("Nice Shot".equals(title) || "Camera Assistant".equals(title)) {
            drawCameraPreview(canvas, w, h);
        } else if ("One Hand Operation+".equals(title) || "Edge touch".equals(title)
                || "Edge touch".equals(title)) {
            drawTouchPreview(canvas, w, h);
        } else if ("SoundAssistant".equals(title)) {
            drawSoundPreview(canvas, w, h);
        } else if ("Wonderland".equals(title) || "Pentastic".equals(title)) {
            drawWonderlandPreview(canvas, w, h);
        } else if ("KeysCafe".equals(title)) {
            drawKeysPreview(canvas, w, h);
        } else if ("Good Lock".equals(title)) {
            drawGoodLockPreview(canvas, w, h);
        } else if ("Home Up".equals(title) || "MultiStar".equals(title)) {
            drawHomePreview(canvas, w, h);
        } else {
            drawGenericPreview(canvas, w, h);
        }
    }

    private void drawPhoneFrame(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(10, 11, 18));
        canvas.drawRoundRect(new RectF(w * .22f, h * .08f, w * .78f, h * .92f),
                dp(22), dp(22), paint);
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(w * .43f, h * .105f, w * .57f, h * .125f),
                dp(4), dp(4), paint);
    }

    private void drawLockPreview(Canvas canvas, float w, float h) {
        drawPhoneFrame(canvas, w, h);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.rgb(31, 42, 70));
        canvas.drawRoundRect(new RectF(w * .24f, h * .15f, w * .76f, h * .88f),
                dp(16), dp(16), paint);
        paint.setColor(Color.WHITE);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(dp(28));
        canvas.drawText("12:45", w * .50f, h * .43f, paint);
        paint.setTextSize(dp(12));
        paint.setColor(Color.rgb(190, 205, 238));
        canvas.drawText("12 January", w * .50f, h * .50f, paint);
        paint.setColor(Color.rgb(255, 110, 158));
        canvas.drawCircle(w * .50f, w > h ? h * .66f : h * .64f,
                dp(7), paint);
        canvas.drawRect(w * .48f, h * .67f, w * .52f, h * .78f, paint);
    }

    private void drawQuickPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(33, 40, 53));
        canvas.drawRoundRect(new RectF(w * .25f, h * .12f, w * .75f, h * .88f),
                dp(18), dp(18), paint);
        for (int i = 0; i < 3; i++) {
            float y = h * (.28f + i * .17f);
            paint.setColor(Color.rgb(44, 54, 68));
            canvas.drawRoundRect(new RectF(w * .30f, y, w * .70f, y + h * .10f),
                    dp(10), dp(10), paint);
            paint.setColor(i == 1 ? Color.rgb(83, 207, 183) : Color.WHITE);
            canvas.drawCircle(w * .36f, y + h * .05f, dp(5), paint);
        }
    }

    private void drawRoutinePreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(64, 51, 112));
        canvas.drawRoundRect(new RectF(w * .20f, h * .12f, w * .80f, h * .88f),
                dp(18), dp(18), paint);
        String[] labels = {"Morning", "Commute", "Night"};
        for (int i = 0; i < labels.length; i++) {
            float y = h * (.27f + i * .18f);
            paint.setColor(Color.WHITE);
            canvas.drawRoundRect(new RectF(w * .28f, y, w * .72f, y + h * .11f),
                    dp(10), dp(10), paint);
            paint.setColor(accent);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(dp(11));
            canvas.drawText(labels[i], w * .50f, y + h * .073f, paint);
        }
    }

    private void drawNotificationPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(58, 42, 68));
        canvas.drawRoundRect(new RectF(w * .18f, h * .11f, w * .82f, h * .89f),
                dp(18), dp(18), paint);
        for (int i = 0; i < 4; i++) {
            float y = h * (.20f + i * .15f);
            paint.setColor(i % 2 == 0 ? Color.rgb(255, 245, 248) : Color.WHITE);
            canvas.drawRoundRect(new RectF(w * .25f, y, w * .75f, y + h * .105f),
                    dp(10), dp(10), paint);
            paint.setColor(accent);
            canvas.drawCircle(w * .31f, y + h * .052f, dp(5), paint);
        }
    }

    private void drawThemePreview(Canvas canvas, float w, float h) {
        int[] colors = {
                Color.rgb(82, 83, 167),
                Color.rgb(224, 111, 142),
                Color.rgb(83, 166, 194),
                Color.rgb(242, 165, 95)
        };
        for (int i = 0; i < 2; i++) {
            for (int j = 0; j < 2; j++) {
                int index = i * 2 + j;
                float left = w * (.21f + j * .31f);
                float top = h * (.17f + i * .34f);
                paint.setColor(colors[index]);
                canvas.drawRoundRect(new RectF(left, top, left + w * .26f,
                        top + h * .27f), dp(14), dp(14), paint);
                paint.setColor(Color.WHITE);
                canvas.drawCircle(left + w * .13f, top + h * .13f, dp(12), paint);
            }
        }
    }

    private void drawLightingPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(18, 20, 42));
        canvas.drawRoundRect(new RectF(w * .20f, h * .10f, w * .80f, h * .90f),
                dp(22), dp(22), paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(dp(8));
        paint.setColor(accent);
        canvas.drawRoundRect(new RectF(w * .23f, h * .13f, w * .77f, h * .87f),
                dp(20), dp(20), paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.rgb(255, 216, 91));
        star(canvas, w * .50f, h * .50f, dp(26), dp(12));
    }

    private void drawBoosterPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(51, 70, 95));
        canvas.drawRoundRect(new RectF(w * .20f, h * .12f, w * .80f, h * .88f),
                dp(18), dp(18), paint);
        for (int i = 0; i < 4; i++) {
            float y = h * (.27f + i * .13f);
            paint.setColor(Color.rgb(92, 112, 132));
            canvas.drawRoundRect(new RectF(w * .29f, y, w * .71f, y + dp(11)),
                    dp(6), dp(6), paint);
            paint.setColor(i == 0 ? Color.rgb(93, 222, 164) : Color.WHITE);
            canvas.drawCircle(w * .33f, y + dp(5), dp(4), paint);
        }
        paint.setColor(accent);
        canvas.drawRoundRect(new RectF(w * .32f, h * .74f, w * .68f, h * .82f),
                dp(8), dp(8), paint);
    }

    private void drawBatteryPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(45, 50, 82));
        canvas.drawRoundRect(new RectF(w * .19f, h * .12f, w * .81f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(w * .28f, h * .24f, w * .72f, h * .70f),
                dp(12), dp(12), paint);
        paint.setColor(accent);
        canvas.drawRoundRect(new RectF(w * .32f, h * .28f, w * .68f, h * .66f),
                dp(8), dp(8), paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(w * .72f, h * .40f, w * .76f, h * .54f, paint);
    }

    private void drawThermalPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(95, 61, 48));
        canvas.drawRoundRect(new RectF(w * .20f, h * .12f, w * .80f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(w * .50f, h * .52f, w * .17f, paint);
        paint.setColor(accent);
        canvas.drawRect(w * .47f, h * .30f, w * .53f, h * .68f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(w * .50f, h * .58f, dp(7), paint);
    }

    private void drawMemoryPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(41, 52, 86));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(dp(9));
        paint.setColor(Color.rgb(100, 190, 255));
        canvas.drawArc(new RectF(w * .27f, h * .22f, w * .73f, h * .68f),
                200, 140, false, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.WHITE);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(dp(20));
        canvas.drawText("62%", w * .50f, h * .56f, paint);
    }

    private void drawMediaPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(35, 74, 61));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(w * .25f, h * .24f, w * .75f, h * .68f),
                dp(12), dp(12), paint);
        paint.setColor(accent);
        canvas.drawCircle(w * .50f, h * .46f, w * .10f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(w * .38f, h * .36f, w * .62f, h * .56f, paint);
    }

    private void drawCameraPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(18, 112, 150));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.rgb(35, 42, 58));
        canvas.drawRoundRect(new RectF(w * .24f, h * .24f, w * .76f, h * .68f),
                dp(12), dp(12), paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(w * .50f, h * .46f, w * .10f, paint);
        paint.setColor(accent);
        canvas.drawCircle(w * .50f, h * .46f, w * .055f, paint);
    }

    private void drawTouchPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(42, 55, 82));
        canvas.drawRoundRect(new RectF(w * .20f, h * .12f, w * .80f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(w * .38f, h * .22f, w * .62f, h * .78f),
                dp(10), dp(10), paint);
        paint.setColor(accent);
        canvas.drawCircle(w * .50f, h * .58f, dp(9), paint);
    }

    private void drawSoundPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(87, 77, 150));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        paint.setStrokeWidth(dp(5));
        for (int i = 0; i < 4; i++) {
            float y = h * (.28f + i * .14f);
            canvas.drawLine(w * .27f, y, w * .73f, y, paint);
            paint.setColor(i % 2 == 0 ? Color.rgb(84, 220, 173) : Color.rgb(255, 145, 176));
            canvas.drawCircle(w * (.38f + i * .08f), y, dp(6), paint);
            paint.setColor(Color.WHITE);
        }
    }

    private void drawWonderlandPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(91, 116, 172));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.rgb(255, 255, 255));
        star(canvas, w * .42f, h * .38f, dp(22), dp(10));
        paint.setColor(Color.rgb(151, 98, 210));
        canvas.drawRoundRect(new RectF(w * .35f, h * .54f, w * .65f, h * .74f),
                dp(12), dp(12), paint);
    }

    private void drawKeysPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(60, 53, 90));
        canvas.drawRoundRect(new RectF(w * .18f, h * .14f, w * .82f, h * .86f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(dp(11));
        String[] row = {"Q W E", "A S D", "Z X C"};
        for (int i = 0; i < row.length; i++) {
            canvas.drawRoundRect(new RectF(w * .25f, h * (.28f + i * .16f),
                            w * .75f, h * (.38f + i * .16f)),
                    dp(7), dp(7), paint);
        }
    }

    private void drawGoodLockPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(203, 45, 107));
        canvas.drawRoundRect(new RectF(w * .20f, h * .12f, w * .80f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(w * .28f, h * .24f, w * .72f, h * .76f),
                dp(12), dp(12), paint);
        paint.setColor(Color.rgb(44, 199, 157));
        canvas.drawRect(w * .30f, h * .26f, w * .49f, h * .48f, paint);
        paint.setColor(Color.rgb(255, 142, 166));
        canvas.drawRect(w * .51f, h * .26f, w * .70f, h * .48f, paint);
        paint.setColor(Color.rgb(248, 218, 106));
        canvas.drawRect(w * .30f, h * .50f, w * .49f, h * .74f, paint);
        paint.setColor(Color.rgb(111, 96, 208));
        canvas.drawRect(w * .51f, h * .50f, w * .70f, h * .74f, paint);
    }

    private void drawHomePreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(38, 80, 115));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        for (int i = 0; i < 3; i++) {
            for (int j = 0; j < 3; j++) {
                paint.setColor(i == 1 && j == 1 ? accent : Color.WHITE);
                canvas.drawCircle(w * (.34f + j * .16f),
                        h * (.32f + i * .16f), dp(7), paint);
            }
        }
    }

    private void drawGenericPreview(Canvas canvas, float w, float h) {
        paint.setColor(Color.rgb(42, 48, 64));
        canvas.drawRoundRect(new RectF(w * .18f, h * .12f, w * .82f, h * .88f),
                dp(18), dp(18), paint);
        paint.setColor(accent);
        canvas.drawCircle(w * .50f, h * .50f, dp(32), paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(w * .50f, h * .50f, dp(12), paint);
    }

    private float dp(float value) {
        return value * getResources().getDisplayMetrics().density;
    }

    private void star(Canvas canvas, float cx, float cy, float outer, float inner) {
        Path path = new Path();
        for (int i = 0; i < 10; i++) {
            double angle = -Math.PI / 2 + i * Math.PI / 5;
            float radius = i % 2 == 0 ? outer : inner;
            float x = (float) (cx + Math.cos(angle) * radius);
            float y = (float) (cy + Math.sin(angle) * radius);
            if (i == 0) path.moveTo(x, y);
            else path.lineTo(x, y);
        }
        path.close();
        paint.setStyle(Paint.Style.FILL);
        canvas.drawPath(path, paint);
    }
}
