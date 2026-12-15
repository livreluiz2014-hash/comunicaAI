export default {
  async fetch(request) {
    return new Response(
      JSON.stringify({
        status: "ok",
        app: "Comunica AÍ"
      }),
      {
        headers: {
          "content-type": "application/json"
        }
      }
    );
  }
};
