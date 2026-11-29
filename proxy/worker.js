// CineTrack TMDB proxy
// Uygulama bu Worker'a istek atar; Worker token'ı ekleyip TMDB'ye iletir.

const TMDB_BASE = "https://api.themoviedb.org";

// Sadece uygulamanın kullandığı yollar (TMDBEndpoint ile aynı).
// TMDBEndpoint'e yeni bir yol eklenirse buraya da eklenip yeniden deploy edilmeli,
// yoksa o istek 404 döner.
const ALLOWED_PATHS = [
  /^\/3\/trending\/movie\/day$/,
  /^\/3\/movie\/(popular|top_rated)$/,
  /^\/3\/movie\/\d+$/,
  /^\/3\/movie\/\d+\/(videos|credits|similar)$/,
  /^\/3\/person\/\d+$/,
  /^\/3\/person\/\d+\/movie_credits$/,
  /^\/3\/genre\/movie\/list$/,
  /^\/3\/search\/movie$/,
  /^\/3\/discover\/movie$/,
];

export default {
  async fetch(request, env) {
    if (request.method !== "GET") {
      return json({ error: "Method not allowed" }, 405);
    }

    const url = new URL(request.url);

    if (!ALLOWED_PATHS.some((pattern) => pattern.test(url.pathname))) {
      return json({ error: "Not found" }, 404);
    }

    // Hız sınırı: IP başına, wrangler.jsonc'deki RATE_LIMITER ayarına göre
    if (env.RATE_LIMITER) {
      const ip = request.headers.get("CF-Connecting-IP") ?? "unknown";
      const { success } = await env.RATE_LIMITER.limit({ key: ip });
      if (!success) {
        return json({ error: "Too many requests" }, 429);
      }
    }

    if (!env.TMDB_TOKEN) {
      return json({ error: "Server misconfigured" }, 500);
    }

    let upstream;
    try {
      upstream = await fetch(TMDB_BASE + url.pathname + url.search, {
        headers: {
          Authorization: `Bearer ${env.TMDB_TOKEN}`,
          accept: "application/json",
        },
      });
    } catch {
      return json({ error: "Upstream unavailable" }, 502);
    }

    return new Response(upstream.body, {
      status: upstream.status,
      headers: {
        "content-type":
          upstream.headers.get("content-type") ?? "application/json",
      },
    });
  },
};

function json(body, status) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json" },
  });
}
