export default defineNuxtConfig({
  devtools: { enabled: true },
  modules: [
    '@pinia/nuxt',
    '@nuxt/ui'
  ],
  css: ['~/assets/css/main.css'],
  typescript: {
    typeCheck: false  // Nonaktifkan type checking
  },
  ssr: true,
  nitro: {
    experimental: {
      wasm: true
    }
  },
  experimental: {
    payloadExtraction: false
  }
})