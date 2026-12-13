<script setup lang="ts">
const user = useUser()
</script>

<template>
  <main v-if="user">
    <header>
      <UUser
        size="3xl"
        :name="user.user_metadata?.name"
        :avatar="{ src: user.user_metadata?.avatar_url }"
      />
    </header>
  </main>
</template>
