#include <3ds.h>
#include <citro2d.h>
#include <string.h>
#include <stdio.h>

int main(int argc, char **argv) {
    gfxInitDefault();
    C3D_Init(C3D_DEFAULT_CMDBUF_SIZE);
    C2D_Init(C2D_DEFAULT_MAX_OBJECTS);
    C2D_Prepare();

    C3D_RenderTarget* top = C2D_CreateScreenTarget(GFX_TOP, GFX_LEFT);
    C3D_RenderTarget* bottom = C2D_CreateScreenTarget(GFX_BOTTOM, GFX_LEFT);

    C2D_TextBuf textBuf = C2D_TextBufNew(4096);
    int score = 0;
    char scoreStr[64];

    while (aptMainLoop()) {
        hidScanInput();
        u32 kDown = hidKeysDown();
        touchPosition touch;
        hidTouchRead(&touch);

        // Выход по Start
        if (kDown & KEY_START) break;

        // Обработка нажатия на нижний экран
        // Экран 3DS: 320x240. Кнопка: x=110..210, y=90..150
        if (kDown & KEY_TOUCH) {
            if (touch.px > 110 && touch.px < 210 && touch.py > 90 && touch.py < 150) {
                score++;
            }
        }

        // Отрисовка
        C3D_FrameBegin(C3D_FRAME_SYNCDRAW);

        // --- ВЕРХНИЙ ЭКРАН ---
        C2D_TargetClear(top, C2D_Color32(20, 30, 40, 255));
        C2D_SceneBegin(top);

        // Заголовок
        C2D_Text title;
        C2D_TextParse(&title, textBuf, "SNIPER CLICKER TEST");
        C2D_TextOptimize(&title);
        C2D_DrawText(&title, C2D_WithColor | C2D_AtBaseline, 50.0f, 50.0f, 0.5f, 0.8f, C2D_Color32(255, 255, 255, 255));

        // Счет
        snprintf(scoreStr, sizeof(scoreStr), "Score: %d", score);
        C2D_Text scoreText;
        C2D_TextParse(&scoreText, textBuf, scoreStr);
        C2D_TextOptimize(&scoreText);
        C2D_DrawText(&scoreText, C2D_WithColor | C2D_AtBaseline, 120.0f, 120.0f, 0.5f, 1.0f, C2D_Color32(100, 255, 100, 255));

        // --- НИЖНИЙ ЭКРАН ---
        C2D_TargetClear(bottom, C2D_Color32(30, 30, 30, 255));
        C2D_SceneBegin(bottom);

        // Инструкция
        C2D_Text instr;
        C2D_TextParse(&instr, textBuf, "Touch the box to click!");
        C2D_TextOptimize(&instr);
        C2D_DrawText(&instr, C2D_WithColor | C2D_AtBaseline, 20.0f, 20.0f, 0.5f, 0.6f, C2D_Color32(200, 200, 200, 255));

        // Рисуем кнопку
        C2D_DrawRectSolid(110, 90, 0.5f, 100, 60, C2D_Color32(200, 50, 50, 255));
        
        C2D_Text btnText;
        C2D_TextParse(&btnText, textBuf, "CLICK");
        C2D_TextOptimize(&btnText);
        C2D_DrawText(&btnText, C2D_WithColor | C2D_AtBaseline, 145.0f, 120.0f, 0.5f, 0.7f, C2D_Color32(255, 255, 255, 255));

        C3D_FrameEnd(0);
    }

    C2D_TextBufDelete(textBuf);
    C2D_Fini();
    C3D_Fini();
    gfxExit();
    return 0;
}
