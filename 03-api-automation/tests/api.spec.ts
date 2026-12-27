
import { test, expect } from '@playwright/test';

test.describe('ReqRes API Tests', () => {

  test('GET existing user - should return user details', async ({ request }) => {
    const response = await request.get('https://reqres.in/api/users/12');

    expect(response.status()).toBe(200);

    const responseBody = await response.json();

    expect(responseBody.data.id).toBe(12);
    expect(responseBody.data.email).toBe('rachel.howell@reqres.in');
    expect(responseBody.data.first_name).toBe('Rachel');
    expect(responseBody.data.last_name).toBe('Howell');
    expect(responseBody.data.avatar).toBe(
      'https://reqres.in/img/faces/12-image.jpg'
    );
  });

  test('GET non-existing user - should return 404', async ({ request }) => {
    const response = await request.get('https://reqres.in/api/users/1234');

    expect(response.status()).toBe(404);

    const responseBody = await response.json();

    expect(responseBody).toEqual({});
  });

});
