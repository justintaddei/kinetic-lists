<script setup lang="ts">
const db = useSupabaseClient()

const activeStore = useLocalStorage(
  'kl-last-active-store',
  undefined as string | undefined,
  { initOnMounted: true }
)

const { coords } = useGeolocation()

const { data: nearestStore } = await useAsyncData(
  'current-store',
  async () => {
    const latitude = coords.value.latitude
    const longitude = coords.value.longitude

    if (
      !Number.isFinite(latitude)
      || !Number.isFinite(longitude)
      || (latitude === 0 && longitude === 0)
    )
      return null

    const { data, error } = await db.rpc('nearby_stores', {
      lat: latitude,
      lng: longitude,
      accuracy: coords.value.accuracy
    })

    if (error) throw error

    const store = data?.[0] ?? null
    if (store) activeStore.value = store.id
    return store
  },
  {
    server: false,
    watch: [coords]
  }
)

const { data: items } = useAsyncData(
  'needed-items',
  async () => {
    if (!activeStore.value) return

    const { data, error } = await db
      .from('store_item_tags')
      .select('...items(*)')
      .eq(`store_id`, activeStore.value)

    if (error) throw error

    return data
  },
  {
    watch: [activeStore]
  }
)
</script>

<template>
  <main>
    <header class="px-3 py-12">
      <!-- <USelectMenu
        v-model="activeStore"
        :items="stores ?? []"
        :loading="false"
        variant="ghost"
        value-key="id"
        label-key="name"
        placeholder="Select a store"
        aria-label="Select store"
        class="w-max"
      />
      <UButton
        icon="i-lucide-plus"
        color="neutral"
        variant="ghost"
        aria-label="Add"
      /> -->
      <h1 class="text-5xl text-balance font-bold leading-tight">
        <span class="text-dimmed">
          Shopping<br />
          at
        </span>
        <span v-if="nearestStore">{{ nearestStore.name }}</span>
        <USkeleton v-else class="inline-block align-baseline h-[0.75em] w-50" />
      </h1>
    </header>

    <UPageList divide>
      <UPageCard
        v-for="item in items"
        :key="item.id"
        :title="item.name"
        variant="ghost"
      />
    </UPageList>
  </main>
</template>
