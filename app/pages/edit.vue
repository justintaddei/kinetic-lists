<script setup lang="ts">
const supabase = useSupabaseClient()

const { data: itemCount } = await useAsyncData('item-count', async () => {
  const { count, error } = await supabase
    .from('items')
    .select('id', { count: 'exact', head: true })

  if (error) throw error

  return count ?? 0
})
</script>

<template>
  <main class="flex flex-col p-4 gap-4">
    <UCard>
      <template #header>
        <div class="flex items-center justify-between">
          <h2 class="font-semibold text-highlighted">Items</h2>
          <UButton label="Manage" size="md" />
        </div>
      </template>
      <p>{{ itemCount }} {{ itemCount === 1 ? 'item' : 'items' }}</p>
    </UCard>
    <UCard>
      <template #header>
        <div class="flex items-center justify-between">
          <h2 class="font-semibold text-highlighted">Stores</h2>
          <UButton label="Manage" size="md" />
        </div>
      </template>
      <p>{{ itemCount }} {{ itemCount === 1 ? 'item' : 'items' }}</p>
    </UCard>
  </main>
</template>
