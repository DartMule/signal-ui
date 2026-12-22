import { test, expect } from '@playwright/test';

for (const mode of ['Original', 'Modern', 'Mono']) {
  for (const fx of [true, false]) {
    test(mode + ' FX ' + fx, async ({page}) => {
      await page.goto('/');
      await page.getByRole('button', {name: mode}).click();
      if (!fx) await page.getByRole('switch', {name:'FX'}).click();
      const screen = page.locator('[data-signal]');
      await expect(screen).toHaveAttribute('data-signal', mode.toLowerCase());
      await expect(screen).toHaveAttribute('data-fx', String(fx));
      await page.mouse.move(0,0);
      await page.evaluate(() => document.fonts.ready);
      await expect(screen).toHaveScreenshot(mode+'-'+fx+'.png');
    });
  }
}
