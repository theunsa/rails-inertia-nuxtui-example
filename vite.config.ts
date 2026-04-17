import inertia from '@inertiajs/vite'
import ui from '@nuxt/ui/vite'
import vue from '@vitejs/plugin-vue'
import { defineConfig } from 'vite'
import RubyPlugin from 'vite-plugin-ruby'

export default defineConfig({
  plugins: [
    RubyPlugin(),
    inertia(),
    vue(),
    ui({
      router: 'inertia',
      ui: {
        colors: {
          primary: 'emerald',
          neutral: 'slate',
        },
      },
    }),
  ],
})
