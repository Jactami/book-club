<template>
  <div class="flex flex-1 flex-col justify-center px-6 py-12 lg:px-8">
    <div class="w-full sm:mx-auto sm:max-w-sm md:max-w-md">
      <UiHeading
        title="Sign in to your account"
        subtitle="Or create a new account if you don't have one yet."
        position="center"
      />
      <SignInForm />
    </div>
  </div>
</template>

<script setup lang="ts">
import SignInForm from '@/components/auth/SignInForm.vue'
import UiHeading from '@/components/ui/UiHeading.vue'
</script>
