<template>
  <UiHeading />

  <div>
    <div v-if="years.length > 1" class="mb-4 flex gap-2">
      <!-- TODO: Turn this into a button/ pill component? -->
      <button
        v-for="year in years"
        :key="year"
        :class="[
          'cursor-pointer rounded-full border px-4 py-1.5 transition-all hover:bg-primary hover:text-on-primary active:scale-95',
          {
            'border-border bg-surface': selectedYear !== year,
            'border-primary bg-primary text-on-primary': selectedYear === year,
          },
        ]"
        @click="selectYear(year)"
      >
        {{ year }}
      </button>
    </div>

    <ol class="grid grid-cols-2 gap-8 sm:grid-cols-3 lg:grid-cols-4 2xl:grid-cols-5">
      <li v-for="item in selectedHistory" :key="item.id" class="min-w-0">
        <BookCard :book="item.books" :date="new Date(item.period)" />
      </li>
    </ol>
  </div>
</template>

<script setup lang="ts">
import BookCard from '@/components/book/BookCard.vue'
import UiHeading from '@/components/ui/UiHeading.vue'
import { dbService } from '@/services/db'
import { useAsyncState } from '@vueuse/core'
import { computed, ref } from 'vue'

const selectedYear = ref<number | null>(null)

const history = useAsyncState(dbService().getHistory, null)

const selectedHistory = computed(() => {
  if (!selectedYear.value) return history.state.value

  return history.state.value?.filter((item) => {
    const year = new Date(item.period).getFullYear()
    return year === selectedYear.value
  })
})

const years = computed(() => {
  const yearSet = new Set<number>()
  history.state.value?.forEach((item) => {
    const year = new Date(item.period).getFullYear()
    yearSet.add(year)
  })

  return Array.from(yearSet).sort((yearA, yearB) => yearB - yearA)
})

function selectYear(year: number) {
  selectedYear.value = selectedYear.value === year ? null : year
}
</script>
