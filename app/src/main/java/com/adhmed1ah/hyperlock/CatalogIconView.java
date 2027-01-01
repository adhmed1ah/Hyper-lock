package com.adhmed1ah.hyperlock;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;

public final class CatalogIconView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final String title;
    private final int baseColor;

    public CatalogIconView(Context context, String title, int baseColor) {
        super(context);
        this.title = title;
        this.baseColor = baseColor;
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int size = Math.round(68 * getResources().getDisplayMetrics().density);
        setMeasuredDimension(size, size);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float size = getWidth();
        float radius = size * 0.28f;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(baseColor);
        canvas.drawRoundRect(new RectF(0, 0, size, size), radius, radius, paint);

        if ("LockStar".equals(title)) {
            drawLockStar(canvas, size);
        } else if ("QuickStar".equals(title)) {
            drawQuickStar(canvas, size);
        } else if ("Routines+".equals(title)) {
            drawRoutines(canvas, size);
        } else if ("ClockFace".equals(title)) {
            drawClockFace(canvas, size);
        } else if ("MultiStar".equals(title)) {
            drawMultiStar(canvas, size);
        } else if ("NavStar".equals(title)) {
            drawNavStar(canvas, size);
        } else if ("Nice Shot".equals(title)) {
            drawNiceShot(canvas, size);
        } else if ("Home Up".equals(title)) {
            drawHomeUp(canvas, size);
        } else if ("NotiStar".equals(title)) {
            drawNotiStar(canvas, size);
        } else if ("RegiStar".equals(title)) {
            drawRegiStar(canvas, size);
        } else if ("EdgeLighting+".equals(title)) {
            drawEdgeLighting(canvas, size);
        } else if ("App Booster".equals(title)) {
            drawRocket(canvas, size);
        } else if (title.contains("Battery")) {
            drawBattery(canvas, size);
        } else if ("Thermal Guardian".equals(title)) {
            drawThermal(canvas, size);
        } else if ("Memory Guardian".equals(title)) {
            drawGauge(canvas, size);
        } else if ("Media File Guardian".equals(title)) {
            drawShieldMedia(canvas, size);
        } else if (title.startsWith("Good Guardians")) {
            drawGuardians(canvas, size);
        } else if ("Theme Park".equals(title)) {
            drawThemePark(canvas, size);
        } else if ("Nice Catch".equals(title)) {
            drawNiceCatch(canvas, size);
        } else if ("One Hand Operation+".equals(title)) {
            drawOneHand(canvas, size);
        } else if ("Edge touch".equals(title)) {
            drawEdgeTouch(canvas, size);
        } else if ("SoundAssistant".equals(title)) {
            drawSliders(canvas, size);
        } else if ("Wonderland".equals(title)) {
            drawWonderland(canvas, size);
        } else if ("KeysCafe".equals(title)) {
            drawKeysCafe(canvas, size);
        } else if ("Pentastic".equals(title)) {
            drawPentastic(canvas, size);
        } else if ("Good Lock".equals(title)) {
            drawGoodLock(canvas, size);
        } else if ("Camera Assistant".equals(title)) {
            drawCameraAssistant(canvas, size);
        } else {
            drawGeneric(canvas, size);
        }
    }

    private void drawLockStar(Canvas canvas, float s) {
        paint.setColor(Color.rgb(24, 34, 94));
        canvas.drawRoundRect(new RectF(s * .16f, s * .16f, s * .84f, s * .84f),
                s * .12f, s * .12f, paint);
        paint.setTextSize(s * .22f);
        paint.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setColor(Color.WHITE);
        canvas.drawText("12:45", s * .50f, s * .43f, paint);
        paint.setColor(Color.rgb(255, 110, 158));
        canvas.drawCircle(s * .50f, s * .66f, s * .055f, paint);
        canvas.drawRect(s * .48f, s * .61f, s * .52f, s * .78f, paint);
    }

    private void drawQuickStar(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .32f, s * .55f, s * .11f, paint);
        paint.setColor(Color.rgb(90, 225, 204));
        canvas.drawRect(s * .48f, s * .43f, s * .57f, s * .70f, paint);
        canvas.drawRect(s * .61f, s * .38f, s * .70f, s * .70f, paint);
        canvas.drawRect(s * .74f, s * .48f, s * .82f, s * .70f, paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(s * .035f);
        paint.setColor(Color.WHITE);
        canvas.drawArc(new RectF(s * .15f, s * .30f, s * .38f, s * .53f),
                160, 200, false, paint);
        paint.setStyle(Paint.Style.FILL);
    }

    private void drawRoutines(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .31f, paint);
        paint.setColor(baseColor);
        paint.setStrokeWidth(s * .09f);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        Path path = new Path();
        path.moveTo(s * .34f, s * .50f);
        path.lineTo(s * .47f, s * .62f);
        path.lineTo(s * .69f, s * .38f);
        canvas.drawPath(path, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setTextSize(s * .12f);
        paint.setTextAlign(Paint.Align.CENTER);
        canvas.drawText("+", s * .76f, s * .76f, paint);
    }

    private void drawClockFace(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .21f, s * .23f, s * .79f, s * .77f),
                s * .10f, s * .10f, paint);
        paint.setColor(Color.rgb(31, 187, 160));
        canvas.drawCircle(s * .50f, s * .50f, s * .20f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .48f, s * .30f, s * .52f, s * .52f, paint);
    }

    private void drawMultiStar(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .23f, s * .20f, s * .77f, s * .76f),
                s * .18f, s * .18f, paint);
        paint.setColor(baseColor);
        canvas.drawCircle(s * .50f, s * .46f, s * .14f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .40f, s * .56f, s * .60f, s * .81f, paint);
        paint.setColor(Color.rgb(175, 255, 218));
        for (int i = 0; i < 5; i++) {
            canvas.drawCircle(s * (0.24f + i * 0.13f), s * .30f,
                    s * .025f, paint);
        }
    }

    private void drawNavStar(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(s * .17f);
        paint.setTypeface(android.graphics.Typeface.MONOSPACE);
        canvas.drawText("BACK", s * .50f, s * .40f, paint);
        canvas.drawText("HOME", s * .50f, s * .58f, paint);
        canvas.drawText("▴", s * .50f, s * .78f, paint);
    }

    private void drawNiceShot(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .25f, paint);
        paint.setColor(baseColor);
        canvas.drawCircle(s * .50f, s * .50f, s * .15f, paint);
        paint.setColor(Color.YELLOW);
        canvas.drawCircle(s * .66f, s * .34f, s * .035f, paint);
        canvas.drawRect(s * .20f, s * .69f, s * .80f, s * .74f, paint);
    }

    private void drawHomeUp(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .42f, s * .20f, paint);
        paint.setColor(baseColor);
        Path roof = new Path();
        roof.moveTo(s * .50f, s * .20f);
        roof.lineTo(s * .76f, s * .42f);
        roof.lineTo(s * .24f, s * .42f);
        roof.close();
        canvas.drawPath(roof, paint);
        paint.setColor(Color.rgb(255, 177, 67));
        canvas.drawRect(s * .42f, s * .55f, s * .58f, s * .73f, paint);
        paint.setColor(Color.rgb(64, 215, 188));
        canvas.drawRect(s * .28f, s * .64f, s * .44f, s * .84f, paint);
    }

    private void drawNotiStar(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .20f, s * .28f, s * .80f, s * .48f),
                s * .06f, s * .06f, paint);
        canvas.drawRoundRect(new RectF(s * .20f, s * .52f, s * .80f, s * .72f),
                s * .06f, s * .06f, paint);
        paint.setColor(Color.rgb(255, 128, 159));
        canvas.drawCircle(s * .68f, s * .38f, s * .035f, paint);
        canvas.drawCircle(s * .68f, s * .62f, s * .035f, paint);
    }

    private void drawRegiStar(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .19f, paint);
        paint.setColor(Color.rgb(255, 210, 78));
        star(canvas, s * .50f, s * .50f, s * .13f, s * .06f);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .29f, s * .28f, s * .025f, paint);
        canvas.drawCircle(s * .72f, s * .66f, s * .025f, paint);
        canvas.drawRect(s * .18f, s * .55f, s * .26f, s * .58f, paint);
    }

    private void drawEdgeLighting(Canvas canvas, float s) {
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(s * .06f);
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .18f, s * .18f, s * .82f, s * .82f),
                s * .18f, s * .18f, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.rgb(255, 219, 87));
        star(canvas, s * .50f, s * .50f, s * .16f, s * .07f);
    }

    private void drawRocket(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        Path rocket = new Path();
        rocket.moveTo(s * .66f, s * .24f);
        rocket.lineTo(s * .73f, s * .58f);
        rocket.lineTo(s * .54f, s * .47f);
        rocket.lineTo(s * .66f, s * .24f);
        canvas.drawPath(rocket, paint);
        paint.setColor(Color.rgb(255, 255, 220));
        canvas.drawCircle(s * .60f, s * .42f, s * .055f, paint);
        paint.setColor(Color.rgb(255, 120, 90));
        canvas.drawRect(s * .42f, s * .55f, s * .51f, s * .66f, paint);
    }

    private void drawBattery(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .23f, s * .27f, s * .77f, s * .73f),
                s * .08f, s * .08f, paint);
        canvas.drawRect(s * .77f, s * .41f, s * .84f, s * .59f, paint);
        paint.setColor(Color.rgb(98, 81, 176));
        Path bolt = new Path();
        bolt.moveTo(s * .54f, s * .29f);
        bolt.lineTo(s * .41f, s * .52f);
        bolt.lineTo(s * .52f, s * .52f);
        bolt.lineTo(s * .46f, s * .70f);
        bolt.lineTo(s * .64f, s * .46f);
        bolt.lineTo(s * .53f, s * .46f);
        bolt.close();
        canvas.drawPath(bolt, paint);
    }

    private void drawThermal(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .43f, s * .20f, s * .57f, s * .58f, paint);
        canvas.drawCircle(s * .50f, s * .65f, s * .18f, paint);
        paint.setColor(baseColor);
        canvas.drawRect(s * .47f, s * .28f, s * .53f, s * .56f, paint);
    }

    private void drawGauge(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(s * .07f);
        canvas.drawArc(new RectF(s * .18f, s * .18f, s * .82f, s * .82f),
                200, 140, false, paint);
        paint.setStyle(Paint.Style.FILL);
        canvas.drawCircle(s * .50f, s * .50f, s * .08f, paint);
        paint.setStrokeWidth(s * .055f);
        canvas.drawLine(s * .50f, s * .50f, s * .68f, s * .34f, paint);
    }

    private void drawShieldMedia(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        Path shield = new Path();
        shield.moveTo(s * .50f, s * .18f);
        shield.lineTo(s * .78f, s * .31f);
        shield.lineTo(s * .78f, s * .58f);
        shield.lineTo(s * .50f, s * .82f);
        shield.lineTo(s * .22f, s * .58f);
        shield.lineTo(s * .22f, s * .31f);
        shield.close();
        canvas.drawPath(shield, paint);
        paint.setColor(baseColor);
        canvas.drawCircle(s * .50f, s * .50f, s * .16f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .43f, s * .40f, s * .57f, s * .58f, paint);
    }

    private void drawGuardians(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .16f, s * .20f, s * .84f, s * .80f),
                s * .16f, s * .16f, paint);
        paint.setColor(Color.rgb(255, 173, 92));
        canvas.drawRect(s * .18f, s * .22f, s * .49f, s * .49f, paint);
        paint.setColor(Color.rgb(75, 196, 144));
        canvas.drawRect(s * .51f, s * .22f, s * .82f, s * .49f, paint);
        paint.setColor(Color.rgb(255, 112, 132));
        canvas.drawRect(s * .18f, s * .51f, s * .49f, s * .78f, paint);
        paint.setColor(Color.rgb(112, 92, 211));
        canvas.drawRect(s * .51f, s * .51f, s * .82f, s * .78f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .68f, s * .35f, s * .08f, paint);
    }

    private void drawThemePark(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        Path mountain = new Path();
        mountain.moveTo(s * .18f, s * .70f);
        mountain.lineTo(s * .39f, s * .38f);
        mountain.lineTo(s * .55f, s * .58f);
        mountain.lineTo(s * .68f, s * .28f);
        mountain.lineTo(s * .84f, s * .70f);
        mountain.close();
        canvas.drawPath(mountain, paint);
        paint.setColor(Color.rgb(43, 190, 150));
        canvas.drawCircle(s * .70f, s * .68f, s * .12f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .22f, s * .72f, s * .78f, s * .79f, paint);
    }

    private void drawNiceCatch(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .28f, paint);
        paint.setColor(baseColor);
        canvas.drawRect(s * .32f, s * .58f, s * .68f, s * .72f, paint);
        paint.setColor(Color.rgb(255, 118, 175));
        canvas.drawRect(s * .60f, s * .32f, s * .74f, s * .54f, paint);
        canvas.drawRect(s * .26f, s * .36f, s * .41f, s * .50f, paint);
    }

    private void drawOneHand(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .20f, s * .15f, s * .80f, s * .82f),
                s * .10f, s * .10f, paint);
        paint.setColor(baseColor);
        canvas.drawRect(s * .29f, s * .24f, s * .71f, s * .72f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .54f, s * .09f, paint);
    }

    private void drawEdgeTouch(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .22f, s * .18f, s * .78f, s * .82f),
                s * .10f, s * .10f, paint);
        paint.setColor(baseColor);
        canvas.drawRect(s * .40f, s * .31f, s * .62f, s * .69f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .055f, paint);
    }

    private void drawSliders(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        paint.setStrokeWidth(s * .055f);
        for (int i = 0; i < 3; i++) {
            float y = s * (.34f + i * .16f);
            canvas.drawLine(s * .20f, y, s * .80f, y, paint);
            float x = s * (.38f + i * .16f);
            paint.setColor(i == 1 ? Color.rgb(72, 220, 173) : Color.rgb(255, 180, 88));
            canvas.drawCircle(x, y, s * .065f, paint);
            paint.setColor(Color.WHITE);
        }
    }

    private void drawWonderland(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        star(canvas, s * .30f, s * .28f, s * .11f, s * .05f);
        star(canvas, s * .69f, s * .38f, s * .07f, s * .03f);
        paint.setColor(Color.rgb(139, 103, 210));
        canvas.drawRect(s * .18f, s * .56f, s * .82f, s * .78f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .44f, s * .42f, s * .64f, s * .58f, paint);
    }

    private void drawKeysCafe(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .18f, s * .20f, s * .82f, s * .80f),
                s * .10f, s * .10f, paint);
        paint.setColor(baseColor);
        canvas.drawRect(s * .24f, s * .30f, s * .76f, s * .70f, paint);
        paint.setColor(Color.WHITE);
        paint.setTextSize(s * .10f);
        paint.setTextAlign(Paint.Align.CENTER);
        canvas.drawText("A  S  D", s * .50f, s * .49f, paint);
    }

    private void drawPentastic(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRect(s * .28f, s * .68f, s * .72f, s * .76f, paint);
        paint.setStrokeWidth(s * .07f);
        paint.setStrokeCap(Paint.Cap.ROUND);
        canvas.drawLine(s * .34f, s * .66f, s * .67f, s * .31f, paint);
        star(canvas, s * .28f, s * .38f, s * .10f, s * .04f);
    }

    private void drawGoodLock(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .22f, s * .22f, s * .78f, s * .78f),
                s * .08f, s * .08f, paint);
        paint.setColor(baseColor);
        canvas.drawRect(s * .29f, s * .29f, s * .71f, s * .71f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .08f, paint);
    }

    private void drawCameraAssistant(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawRoundRect(new RectF(s * .20f, s * .28f, s * .80f, s * .72f),
                s * .08f, s * .08f, paint);
        canvas.drawRect(s * .36f, s * .20f, s * .64f, s * .32f, paint);
        paint.setColor(baseColor);
        canvas.drawCircle(s * .50f, s * .50f, s * .14f, paint);
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .07f, paint);
    }

    private void drawGeneric(Canvas canvas, float s) {
        paint.setColor(Color.WHITE);
        canvas.drawCircle(s * .50f, s * .50f, s * .19f, paint);
        paint.setColor(baseColor);
        canvas.drawCircle(s * .50f, s * .50f, s * .11f, paint);
    }

    private void star(Canvas canvas, float cx, float cy, float outer,
                      float inner) {
        Path path = new Path();
        for (int i = 0; i < 10; i++) {
            double angle = -Math.PI / 2 + i * Math.PI / 5;
            float radius = i % 2 == 0 ? outer : inner;
            float x = (float) (cx + Math.cos(angle) * radius);
            float y = (float) (cy + Math.sin(angle) * radius);
            if (i == 0) {
                path.moveTo(x, y);
            } else {
                path.lineTo(x, y);
            }
        }
        path.close();
        canvas.drawPath(path, paint);
    }
}
