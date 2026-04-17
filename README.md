# rails-inertia-nuxtui-example

This project is a Rails 8.1 app using:

- `inertia_rails` for the Rails adapter
- `@inertiajs/vue3` for the client runtime
- `vite_rails` for frontend bundling
- `@nuxt/ui` v4 in a plain Vue app, without Nuxt

The root page is a small dashboard showcase rendered by Rails and hydrated by Inertia at `/`.

## Run It

Install gems and JS dependencies:

```bash
bundle install
pnpm install
```

If pnpm asks to approve build scripts on first install, run:

```bash
pnpm approve-builds
```

Approve `esbuild` and `vue-demi`. This repo already stores that approval in `pnpm-workspace.yaml`.

Start Rails and Vite together:

```bash
bin/dev
```

Then open the Rails URL printed by `bin/dev` (typically `http://localhost:3000`).

## Important Files

- `config/routes.rb`: routes the root request to the dashboard controller
- `app/controllers/dashboard_controller.rb`: sends props from Rails to Vue
- `app/views/layouts/application.html.erb`: Vite + Inertia layout, with the Nuxt UI `isolate` wrapper
- `app/javascript/entrypoints/inertia.ts`: bootstraps Inertia and installs the Nuxt UI Vue plugin
- `app/javascript/styles/application.css`: imports Tailwind CSS and Nuxt UI
- `app/javascript/pages/dashboard/index.vue`: the example dashboard page
- `vite.config.ts`: Vite config with Vue, Inertia, and Nuxt UI configured for `router: 'inertia'`

## Manual Setup Steps For Future Projects

These are the exact steps I would use again for a fresh Rails -> Inertia -> Vue -> Nuxt UI app.

### 1. Create a Rails app

```bash
rails new my-app
cd my-app
```

If you start from the default Rails app, it will usually include `importmap`. That is fine, but you should stop using `javascript_importmap_tags` once Vite is in place.

### 2. Add the Rails-side gems

```bash
bundle add vite_rails inertia_rails
bundle exec vite install
```

`vite install` creates `config/vite.json`, `bin/vite`, `Procfile.dev`, and the base Vite setup. Run it before the Inertia generator so Inertia can detect Vite properly.

### 3. Install Inertia for Vue

```bash
bin/rails generate inertia:install \
  --framework=vue \
  --typescript \
  --package-manager=pnpm \
  --no-interactive \
  --no-tailwind
```

Notes:

- I used `--no-tailwind` intentionally because Nuxt UI v4 already expects the JS `tailwindcss` package in the Vue app.
- The generator creates the Inertia controller, entrypoint, and Vue page structure.

### 4. Install Nuxt UI v4

```bash
pnpm add @nuxt/ui tailwindcss
```

If pnpm blocks package build scripts, approve the required ones once:

```bash
pnpm approve-builds
```

Approve `esbuild` and `vue-demi`, then commit the generated `pnpm-workspace.yaml` so future installs stay non-interactive.

This follows the current Vue installation guidance from Nuxt UI:

- https://ui.nuxt.com/docs/getting-started/installation/vue

Nuxt UI’s Vue docs explicitly support plain Vite and Inertia setups.

### 5. Update `vite.config.ts`

Add the Nuxt UI Vite plugin and configure it for Inertia routing:

```ts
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
      router: 'inertia'
    })
  ]
})
```

`router: 'inertia'` is the important part for Nuxt UI links and navigation helpers in an Inertia app.

### 6. Import Tailwind CSS and Nuxt UI in your frontend CSS

Create a stylesheet such as `app/javascript/styles/application.css`:

```css
@import "tailwindcss";
@import "@nuxt/ui";
```

Then import that stylesheet from your Inertia entrypoint.

### 7. Install the Nuxt UI Vue plugin in the Inertia app

In `app/javascript/entrypoints/inertia.ts`:

```ts
import '../styles/application.css'
import { createInertiaApp } from '@inertiajs/vue3'
import ui from '@nuxt/ui/vue-plugin'

createInertiaApp({
  pages: '../pages',
  withApp: (app) => {
    app.use(ui)
  }
})
```

This is the Rails/Vite equivalent of the current Nuxt UI Vue setup docs.

### 8. Wrap your page content in `UApp`

Nuxt UI requires the `UApp` wrapper for global app behavior such as overlays, tooltips, and toast support:

```vue
<template>
  <UApp>
    <YourPage />
  </UApp>
</template>
```

### 9. Update the Rails layout

Your layout should:

- remove `javascript_importmap_tags`
- load the Vite client and the Inertia entrypoint
- keep the Inertia head helpers
- wrap the rendered app in an `isolate` container

Minimal example:

```erb
<%= vite_client_tag %>
<%= vite_typescript_tag "inertia" %>
<%= inertia_ssr_head %>
```

And in the body:

```erb
<body>
  <div class="isolate">
    <%= yield %>
  </div>
</body>
```

The `isolate` wrapper is recommended by the Nuxt UI Vue docs for correct overlay and stacking behavior.

### 10. Create a controller and page pair

Example route:

```rb
root "dashboard#index"
```

Example controller:

```rb
class DashboardController < InertiaController
  def index
    render inertia: {
      stats: [
        { label: "Active pilots", value: "12" }
      ]
    }
  end
end
```

Corresponding page:

```text
app/javascript/pages/dashboard/index.vue
```

Inertia Rails maps the controller/action to the Vue page path, so `DashboardController#index` renders `dashboard/index.vue`.

### 11. Add the optional Nuxt UI type files to TS config and `.gitignore`

Nuxt UI may generate:

- `auto-imports.d.ts`
- `components.d.ts`

If those files appear in your project, add them to:

- `.gitignore`
- `tsconfig.app.json` `include`

If you want better type support for Nuxt UI theme aliases, also add:

```json
"#build/ui": ["./node_modules/.nuxt-ui/ui"],
"#build/ui/*": ["./node_modules/.nuxt-ui/ui/*"]
```

to TypeScript `paths`.

## Reference Docs Used

- Inertia Rails server-side setup: https://inertia-rails.dev/guide/server-side-setup
- Inertia Rails client-side setup: https://inertia-rails.dev/guide/client-side-setup
- Nuxt UI Vue installation: https://ui.nuxt.com/docs/getting-started/installation/vue
