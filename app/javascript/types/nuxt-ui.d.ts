declare module '@nuxt/ui/runtime/vue/stubs/base' {
  export const useColorMode: () =>
    | {
        forced: true
        preference?: undefined
        readonly value?: undefined
      }
    | {
        forced: false
        preference: 'dark' | 'light' | 'system'
        readonly value: string
      }
}
