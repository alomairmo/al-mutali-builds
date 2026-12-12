export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (url.pathname === "/Al-Mutali") {
      return Response.redirect(url.origin + "/Al-Mutali/" + url.search, 308);
    }
    const prefix = "/Al-Mutali/";
    if (url.pathname.startsWith(prefix)) {
      url.pathname = "/" + url.pathname.slice(prefix.length);
    }
    const response = await env.ASSETS.fetch(new Request(url, request));
    const secured = new Response(response.body, response);
    secured.headers.set(
      "Permissions-Policy",
      "camera=(), microphone=(self), geolocation=()",
    );
    return secured;
  },
};
