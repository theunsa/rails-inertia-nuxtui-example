import '../styles/application.css'
import { createInertiaApp } from '@inertiajs/vue3'
import ui from '@nuxt/ui/vue-plugin'

const appName = import.meta.env.VITE_APP_NAME || 'Rails x Inertia x Nuxt UI'

createInertiaApp({
  pages: '../pages',
  title: (title) => (title ? `${title} - ${appName}` : appName),

  defaults: {
    form: {
      forceIndicesArrayFormatInFormData: false,
      withAllErrors: true,
    },
    visitOptions: () => {
      return { queryStringArrayFormat: 'brackets' }
    },
  },
  withApp: (app) => {
    app.use(ui)
  },
}).catch((error) => {
  // This ensures this entrypoint is only loaded on Inertia pages
  // by checking for the presence of the root element (#app by default).
  // Feel free to remove this `catch` if you don't need it.
  if (document.getElementById('app')) {
    throw error
  } else {
    console.error(
      'Missing root element.\n\n' +
      'If you see this error, it probably means you loaded Inertia.js on non-Inertia pages.\n' +
      'Consider moving <%= vite_typescript_tag "inertia" %> to the Inertia-specific layout instead.',
    )
  }
})
