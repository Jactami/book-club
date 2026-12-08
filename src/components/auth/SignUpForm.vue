<template>
  <form class="space-y-4" :actions="false" @submit.prevent="handleSignUp">
    <InputField
      id="first_name"
      v-model="firstName"
      type="text"
      name="first_name"
      :label="t('auth.firstName')"
      :placeholder="t('auth.firstName')"
      autocomplete="first_name"
      autofocus
      required
    />
    <InputField
      id="last_name"
      v-model="lastName"
      type="text"
      name="last_name"
      :label="t('auth.lastName')"
      :placeholder="t('auth.lastName')"
      autocomplete="last_name"
      required
    />

    <InputField
      id="password"
      v-model="password"
      type="password"
      name="password"
      :label="t('auth.password')"
      :placeholder="t('auth.password')"
      required
    >
    </InputField>

    <InputField
      id="password_confirm"
      v-model="passwordConfirm"
      type="password"
      name="password_confirm"
      :label="t('auth.passwordConfirm')"
      :placeholder="t('auth.passwordConfirm')"
      :validation="() => password === passwordConfirm"
      required
    >
    </InputField>

    <div class="flex justify-center pt-2">
      <UiButton type="submit" class="w-full">
        {{ t('auth.signUp') }}
      </UiButton>
    </div>
  </form>
</template>

<script setup lang="ts">
import InputField from '@/components/input/InputField.vue'
import { ref } from 'vue'
import { useI18n } from 'vue-i18n'
import UiButton from '@/components/ui/UiButton.vue'
import { useAuthStore } from '@/stores/auth'
import { useRouter } from 'vue-router'

const { t } = useI18n()
const auth = useAuthStore()
const router = useRouter()

const firstName = ref('')
const lastName = ref('')
const password = ref('')
const passwordConfirm = ref('')

async function handleSignUp() {
  // TODO: Show error message if passwords don't match
  if (password.value !== passwordConfirm.value) return

  try {
    await auth.signUp(password.value, firstName.value, lastName.value)
    router.push({ name: 'home' })
  } catch (err) {
    // TODO: Error handling
    console.error(err)
  }
}
</script>
