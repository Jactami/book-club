<template>
  <div class="flex flex-1 flex-col justify-center px-6 py-12 lg:px-8">
    <div class="w-full sm:mx-auto sm:max-w-sm md:max-w-md">
      <UiHeading position="center" />
      <SignUpForm />
    </div>
  </div>
</template>

<script setup lang="ts">
import SignUpForm from '@/components/auth/SignUpForm.vue'
import UiHeading from '@/components/ui/UiHeading.vue'
</script>
