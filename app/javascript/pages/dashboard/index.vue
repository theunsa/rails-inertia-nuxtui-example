<template>
  <UApp>
    <Head title="Nuxt UI Dashboard" />

    <div class="px-4 py-6 sm:px-6 lg:px-10">
      <div class="mx-auto max-w-7xl space-y-6">
        <section class="dashboard-panel dashboard-panel--hero">
          <div class="pointer-events-none absolute inset-0 overflow-hidden">
            <div class="dashboard-orb dashboard-orb--mint" />
            <div class="dashboard-orb dashboard-orb--amber" />
          </div>

          <div class="relative mb-4 flex items-start justify-end gap-3">
            <USelectMenu
              v-model="selectedColorMode"
              :items="colorModeOptions"
              :icon="selectedColorMode.icon"
              size="lg"
              color="neutral"
              variant="outline"
              :search-input="false"
              :ui="{ base: 'min-w-34 rounded-full border-white/70 bg-white/80 dark:border-white/10 dark:bg-slate-900/80' }"
            />

            <UColorModeButton
              size="lg"
              color="neutral"
              variant="outline"
              :ui="{ base: 'rounded-full border-white/70 bg-white/80 dark:border-white/10 dark:bg-slate-900/80' }"
            >
              <template #fallback>
                <UButton loading color="neutral" variant="outline" size="lg" class="rounded-full" />
              </template>
            </UColorModeButton>
          </div>

          <div class="relative grid gap-6 lg:grid-cols-[1.6fr_0.9fr]">
            <div class="space-y-5">
              <div class="flex flex-wrap items-center gap-3">
                <UBadge color="primary" variant="soft" label="Rails + Inertia + Nuxt UI v4" />
                <UBadge color="neutral" variant="outline" :label="generated_at" />
              </div>

              <div class="space-y-3">
                <p class="font-display text-5xl leading-none tracking-tight text-slate-950 dark:text-white sm:text-6xl">
                  A plain Vue dashboard delivered through Rails.
                </p>
                <p class="max-w-2xl text-sm leading-6 text-slate-600 dark:text-slate-300 sm:text-base">
                  This page is rendered by Rails, hydrated by Inertia, and styled with Nuxt UI v4 running
                  without Nuxt. It showcases cards, badges, buttons, inputs, avatars, progress bars, and a table.
                </p>
              </div>

              <div class="flex flex-wrap gap-3">
                <UButton
                  label="Inertia Rails Setup"
                  to="https://inertia-rails.dev/guide/server-side-setup"
                  target="_blank"
                />
                <UButton
                  label="Nuxt UI Vue Setup"
                  to="https://ui.nuxt.com/docs/getting-started/installation/vue"
                  target="_blank"
                  color="neutral"
                  variant="soft"
                />
              </div>
            </div>

            <UCard
              variant="subtle"
              :ui="{
                root: 'border border-white/70 bg-white/85 shadow-[0_28px_80px_-38px_rgba(15,23,42,0.55)] dark:border-white/10 dark:bg-slate-950/85',
                body: 'space-y-5'
              }"
            >
              <template #header>
                <div class="flex items-center justify-between gap-3">
                  <div>
                    <p class="text-xs font-semibold uppercase tracking-[0.22em] text-slate-500 dark:text-slate-400">
                      Launch desk
                    </p>
                    <p class="mt-1 text-lg font-semibold text-slate-900 dark:text-white">
                      Search the next cutover
                    </p>
                  </div>
                  <UBadge color="success" variant="soft" label="3 ready today" />
                </div>
              </template>

              <UInput
                v-model="search"
                placeholder="Filter releases, owners, or status"
                size="lg"
              />

              <div class="space-y-2">
                <div class="flex items-center justify-between text-sm text-slate-600 dark:text-slate-300">
                  <span>Average workstream completion</span>
                  <span class="font-semibold text-slate-900 dark:text-white">{{ averageProgress }}%</span>
                </div>
                <UProgress
                  :model-value="averageProgress"
                  :get-value-label="getProgressValueLabel"
                  :get-value-text="getProgressValueText"
                  status
                />
              </div>

              <div class="space-y-3">
                <div class="flex items-center justify-between text-sm">
                  <span class="font-medium text-slate-900 dark:text-white">Core squad</span>
                  <span class="text-slate-500 dark:text-slate-400">{{ teammates.length }} people</span>
                </div>

                <UAvatarGroup size="lg" :max="4">
                  <UAvatar
                    v-for="teammate in teammates"
                    :key="teammate.name"
                    :src="teammate.avatar"
                    :alt="teammate.name"
                    loading="lazy"
                  />
                </UAvatarGroup>

                <div class="grid gap-2 sm:grid-cols-2">
                  <div
                    v-for="teammate in teammates.slice(0, 4)"
                    :key="teammate.name"
                    class="rounded-2xl border border-slate-200/80 bg-slate-50/80 px-3 py-3 dark:border-white/10 dark:bg-slate-900/70"
                  >
                    <p class="text-sm font-semibold text-slate-900 dark:text-white">{{ teammate.name }}</p>
                    <p class="mt-1 text-xs uppercase tracking-[0.18em] text-slate-500 dark:text-slate-400">{{ teammate.role }}</p>
                  </div>
                </div>
              </div>
            </UCard>
          </div>
        </section>

        <section class="grid gap-4 md:grid-cols-2 xl:grid-cols-4">
          <UCard
            v-for="(stat, index) in stats"
            :key="stat.label"
            variant="soft"
            :class="['dashboard-rise', `dashboard-rise--${index + 1}`]"
            :ui="{
              root: 'border border-white/75 bg-white/82 shadow-[0_22px_50px_-32px_rgba(15,23,42,0.48)] dark:border-white/10 dark:bg-slate-950/82'
            }"
          >
            <template #header>
              <div class="flex items-center justify-between gap-3">
                <p class="text-sm font-medium text-slate-600 dark:text-slate-300">{{ stat.label }}</p>
                <UBadge :color="stat.tone" variant="soft" :label="stat.change" />
              </div>
            </template>

            <p class="text-4xl font-semibold tracking-tight text-slate-950 dark:text-white">{{ stat.value }}</p>
          </UCard>
        </section>

        <section class="grid gap-6 xl:grid-cols-[1.25fr_0.95fr]">
          <UCard
            :ui="{
              root: 'border border-white/75 bg-white/88 shadow-[0_26px_60px_-38px_rgba(15,23,42,0.5)] dark:border-white/10 dark:bg-slate-950/88'
            }"
          >
            <template #header>
              <div class="flex flex-wrap items-end justify-between gap-4">
                <div>
                  <p class="text-xs font-semibold uppercase tracking-[0.22em] text-slate-500 dark:text-slate-400">
                    Release queue
                  </p>
                  <p class="mt-1 text-2xl font-semibold tracking-tight text-slate-950 dark:text-white">
                    Upcoming milestones
                  </p>
                </div>

                <UBadge
                  color="neutral"
                  variant="outline"
                  :label="`${filteredReleases.length} visible items`"
                />
              </div>
            </template>

            <UTable :data="filteredReleases" class="flex-1">
              <template #caption>
                Filter the table with the launch desk search to prove the Vue layer is live.
              </template>
            </UTable>
          </UCard>

          <div class="space-y-4">
            <UCard
              v-for="stream in workstreams"
              :key="stream.name"
              variant="soft"
              :ui="{
                root: 'border border-white/75 bg-white/82 shadow-[0_22px_52px_-36px_rgba(15,23,42,0.45)] dark:border-white/10 dark:bg-slate-950/82'
              }"
            >
              <template #header>
                <div class="flex items-start justify-between gap-4">
                  <div>
                    <p class="text-lg font-semibold text-slate-950 dark:text-white">{{ stream.name }}</p>
                    <p class="mt-1 text-xs uppercase tracking-[0.18em] text-slate-500 dark:text-slate-400">{{ stream.owner }}</p>
                  </div>
                  <UBadge color="primary" variant="soft" :label="`${stream.progress}%`" />
                </div>
              </template>

              <div class="space-y-4">
                <p class="text-sm leading-6 text-slate-600 dark:text-slate-300">
                  {{ stream.summary }}
                </p>

                <UProgress
                  :model-value="stream.progress"
                  :get-value-label="getProgressValueLabel"
                  :get-value-text="getProgressValueText"
                />
              </div>

              <template #footer>
                <div class="flex items-center justify-between gap-3">
                  <p class="text-xs uppercase tracking-[0.18em] text-slate-500 dark:text-slate-400">Signal check</p>
                  <UButton label="Open lane" color="neutral" variant="soft" size="sm" />
                </div>
              </template>
            </UCard>
          </div>
        </section>
      </div>
    </div>
  </UApp>
</template>

<script setup lang="ts">
import { computed, ref } from 'vue'
import { Head } from '@inertiajs/vue3'
import { useColorMode } from '@nuxt/ui/runtime/vue/stubs/base'

type StatTone = 'success' | 'info' | 'warning' | 'neutral'
type ColorModePreference = 'system' | 'light' | 'dark'

type Stat = {
  label: string
  value: string
  change: string
  tone: StatTone
}

type Workstream = {
  name: string
  owner: string
  progress: number
  summary: string
}

type Teammate = {
  name: string
  role: string
  avatar: string
}

type Release = {
  release: string
  owner: string
  status: string
  cutover: string
}

type ColorModeOption = {
  label: string
  value: ColorModePreference
  icon: string
}

const props = defineProps<{
  generated_at: string
  stats: Stat[]
  workstreams: Workstream[]
  teammates: Teammate[]
  releases: Release[]
}>()

const search = ref('')
const colorMode = useColorMode()
const colorModeOptions: ColorModeOption[] = [
  { label: 'System', value: 'system', icon: 'i-lucide-monitor' },
  { label: 'Light', value: 'light', icon: 'i-lucide-sun' },
  { label: 'Dark', value: 'dark', icon: 'i-lucide-moon' },
]

const selectedColorMode = computed<ColorModeOption>({
  get() {
    const preference = 'preference' in colorMode && colorMode.preference ? colorMode.preference : 'system'

    return colorModeOptions.find((option) => option.value === preference) ?? colorModeOptions[0]
  },
  set(option) {
    if ('preference' in colorMode) {
      colorMode.preference = option.value
    }
  },
})

const averageProgress = computed(() => {
  const total = props.workstreams.reduce((sum, stream) => sum + stream.progress, 0)
  return Math.round(total / props.workstreams.length)
})

const getProgressValueLabel = (...args: unknown[]) => {
  const [value, max] = args as [number | null | undefined, number | undefined]

  if (value == null) return 'In progress'

  return `${Math.round((value / (max ?? 100)) * 100)}%`
}

const getProgressValueText = (...args: unknown[]) => {
  const [value, max] = args as [number | null | undefined, number | undefined]

  if (value == null) return 'Progress in motion'

  return `${Math.round((value / (max ?? 100)) * 100)} percent complete`
}

const filteredReleases = computed(() => {
  const term = search.value.trim().toLowerCase()

  if (!term) return props.releases

  return props.releases.filter((release) =>
    [release.release, release.owner, release.status, release.cutover].some((value) =>
      value.toLowerCase().includes(term),
    ),
  )
})
</script>
