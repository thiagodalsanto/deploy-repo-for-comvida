// Worker das builds Flutter web (versão adaptada e versão standard).
//
// As builds são servidas como assets estáticos nas subpastas
// /adapted/ e /standard/ do domínio. O fallback abaixo implementa o
// comportamento de SPA: quando a URL de um deep link (ex.: /adapted/login
// após um refresh) não corresponde a um arquivo, servimos o index.html
// da respectiva subpasta para o roteador (Beamer) assumir a rota.
export default {
  async fetch(request, env) {
    // Canonicalização: www.thiagodalsanto.pt -> thiagodalsanto.pt,
    // preservando caminho e query (landing, /adapted/, /standard/).
    const requestUrl = new URL(request.url);
    const isWww = requestUrl.hostname === 'www.thiagodalsanto.pt';
    if (isWww) {
      const redirectUrl = new URL(request.url);
      redirectUrl.hostname = 'thiagodalsanto.pt';
      return Response.redirect(redirectUrl.toString(), 308);
    }

    const asset = await env.ASSETS.fetch(request);
    if (asset.status !== 404) return asset;

    const url = new URL(request.url);
    const prefix = url.pathname.startsWith('/standard/') ? '/standard/' : '/adapted/';
    return env.ASSETS.fetch(new Request(new URL(`${prefix}index.html`, url.origin)));
  },
};
