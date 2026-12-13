<script setup lang="ts">
const supabase = useSupabaseClient()
const redirect = useSupabaseCookieRedirect()
const { signInWithGitHub } = useSignInWithGitHub()
const credentials = reactive({ email: '', password: '' })
const isSubmitting = ref(false)
const errorMessage = ref('')

definePageMeta({
  // Reached by the `redirect` middleware of @nuxtjs/supabase, so it must stay public.
  title: 'Sign in'
})

async function signInWithEmail() {
  if (isSubmitting.value) return

  isSubmitting.value = true
  errorMessage.value = ''

  try {
    const { error } = await supabase.auth.signInWithPassword({
      email: credentials.email.trim(),
      password: credentials.password
    })

    if (error) {
      errorMessage.value =
        "We couldn't sign you in. Check your email and password."
      return
    }

    await navigateTo(redirect.pluck() || '/', { replace: true })
  } catch {
    errorMessage.value = 'Sign-in is temporarily unavailable. Please try again.'
  } finally {
    isSubmitting.value = false
  }
}
</script>

<template>
  <UContainer class="flex min-h-[60vh] items-center justify-center py-16">
    <UCard class="w-full max-w-sm">
      <template #header>
        <div class="flex flex-col gap-1">
          <h1 class="text-lg font-semibold">Sign in to Kinetic Lists</h1>
          <p class="text-sm text-muted">
            Todo lists are private to your account: Postgres row-level security
            scopes every row to your user id.
          </p>
        </div>
      </template>

      <form class="space-y-4" @submit.prevent="signInWithEmail">
        <UFormField label="Email" name="email" required>
          <UInput
            v-model="credentials.email"
            class="w-full"
            type="email"
            autocomplete="email"
            placeholder="you@example.com"
            required
          />
        </UFormField>

        <UFormField label="Password" name="password" required>
          <UInput
            v-model="credentials.password"
            class="w-full"
            type="password"
            autocomplete="current-password"
            required
          />
        </UFormField>

        <p v-if="errorMessage" class="text-sm text-error" role="alert">
          {{ errorMessage }}
        </p>

        <UButton
          type="submit"
          block
          size="lg"
          icon="i-lucide-mail"
          :loading="isSubmitting"
          :disabled="isSubmitting"
          label="Sign in"
        />
      </form>

      <USeparator label="or" class="my-6" />

      <UButton
        block
        size="lg"
        color="neutral"
        variant="subtle"
        icon="i-simple-icons-github"
        label="Continue with GitHub"
        @click="signInWithGitHub()"
      />
    </UCard>
  </UContainer>
</template>
