<template>
  <header
    class="my-6"
    :class="{
      'text-left': position === 'left',
      'text-center': position === 'center',
    }"
  >
    <h1 class="text-3xl leading-tight font-bold text-pretty sm:text-4xl">{{ title }}</h1>
    <p v-if="subtitle" class="mt-2 leading-tight text-pretty text-text-muted">
      {{ subtitle }}
    </p>
  </header>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import { useRoute } from 'vue-router'

interface HeadingProps {
  title?: string
  subtitle?: string
  position?: 'left' | 'center'
}

const props = withDefaults(defineProps<HeadingProps>(), {
  position: 'left',
})

const { t } = useI18n()
const route = useRoute()

// Compute heading based on current route
const title = computed(() => props.title || t(`nav.${route.name?.toString()}.title`))
const subtitle = computed(() => props.subtitle || t(`nav.${route.name?.toString()}.subtitle`))
</script>
