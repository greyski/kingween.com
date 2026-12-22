// Static site; the only dynamic path is the D6 daily puzzle. The daily Action
// commits d6/daily.json to the repo, so read the committed copy and fall back to
// the deployed asset if GitHub is unreachable.
const DAILY = "https://raw.githubusercontent.com/greyski/kingween.com/main/public/d6/daily.json";

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.pathname === "/d6/daily.json") {
      try {
        const res = await fetch(DAILY, { cf: { cacheTtl: 300, cacheEverything: true } });
        if (res.ok) {
          return new Response(res.body, {
            headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-cache" },
          });
        }
      } catch {}
    }
    return env.ASSETS.fetch(request);
  },
};
