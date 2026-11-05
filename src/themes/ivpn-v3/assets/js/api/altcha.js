// The altcha widget fetches challenges straight from the ALTCHA Sentinel server
// (https://altcha.org/docs/sentinel/); the API key is public by design.
//
// `nonce` is appended so no proxy/browser serves a cached (possibly already
// used or expired) challenge.
export function altchaChallengeUrl(nonce = '') {
    const base = (import.meta.env.VITE_APP_ALTCHA_URL || '').replace(/\/+$/, '');
    const apiKey = encodeURIComponent(import.meta.env.VITE_APP_ALTCHA_API_KEY || '');

    return `${base}/v1/challenge?apiKey=${apiKey}&v=${encodeURIComponent(nonce)}`;
}
