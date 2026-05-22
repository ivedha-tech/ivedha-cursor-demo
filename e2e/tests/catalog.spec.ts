import { test, expect } from '@playwright/test';

async function gotoCatalog(page: import('@playwright/test').Page) {
  const productsLoaded = page.waitForResponse(
    (res) =>
      res.url().includes('/api/v1/products') && res.status() === 200,
  );
  await page.goto('/');
  await productsLoaded;
}

test.describe('catalog', () => {
  test('product grid is visible', async ({ page }) => {
    await gotoCatalog(page);
    await expect(page.getByTestId('product-grid')).toBeVisible();
    await expect(page.getByTestId('product-card')).toHaveCount(10);
  });

  test('search filters products', async ({ page }) => {
    await gotoCatalog(page);
    const filtered = page.waitForResponse(
      (res) =>
        res.url().includes('/api/v1/products?q=headphones') &&
        res.status() === 200,
    );
    await page.getByTestId('search-input').fill('headphones');
    await filtered;
    await expect(page.getByTestId('product-card')).toHaveCount(1);
    await expect(page.getByRole('heading', { name: 'Wireless Headphones' })).toBeVisible();
  });

  test('search shows empty state when no matches', async ({ page }) => {
    await gotoCatalog(page);
    const filtered = page.waitForResponse(
      (res) =>
        res.url().includes('/api/v1/products?q=zzznomatch') &&
        res.status() === 200,
    );
    await page.getByTestId('search-input').fill('zzznomatch');
    await filtered;
    await expect(page.getByTestId('catalog-empty')).toBeVisible();
    await expect(page.getByTestId('product-grid')).not.toBeVisible();
  });
});
