<script setup>
import { ref } from 'vue'
import { router, Head } from '@inertiajs/vue3'
import TrackingLayout from '@/Layouts/TrackingLayout.vue'

const props = defineProps({
  result: Object,   // tracking record or null
  query: String     // search input
})

const trackingNumber = ref(props.query ?? '')

function search() {
  if (!trackingNumber.value) return
  router.get('/tracking/track/search', { tracking_number: trackingNumber.value }, {
    preserveState: true,
    preserveScroll: true
  })
}
</script>

<template>
  <Head title="Track Package" />

  <TrackingLayout>
    <div class="space-y-6">
      <div class="bg-gradient-to-r from-green-600 via-emerald-600 to-teal-600 rounded-2xl p-6 text-white shadow-2xl">
        <h1 class="text-3xl font-bold mb-2">Track Package</h1>
        <p class="text-green-100">Enter a tracking number to view its current status.</p>
      </div>

      <div class="bg-white dark:bg-gray-800 rounded-2xl shadow-lg border border-gray-100 dark:border-gray-700 p-6">
        <form @submit.prevent="search" class="flex gap-2">
          <input
            v-model="trackingNumber"
            placeholder="Enter tracking number..."
            class="flex-1 p-3 rounded-xl bg-gray-50 dark:bg-gray-900 border border-gray-200 dark:border-gray-700 text-gray-900 dark:text-white"
          />
          <button class="bg-green-600 hover:bg-green-500 text-white px-5 py-3 rounded-xl font-semibold">
            Search
          </button>
        </form>
      </div>

      <div v-if="props.query" class="bg-white dark:bg-gray-800 rounded-2xl shadow-lg border border-gray-100 dark:border-gray-700 p-6">
        <template v-if="props.result">
          <h2 class="text-xl font-bold text-gray-900 dark:text-white mb-4">
            Result for: <span class="text-green-500">{{ props.query }}</span>
          </h2>

          <div class="grid gap-3">
            <div class="flex justify-between">
              <span class="text-gray-500 dark:text-gray-400">Tracking Number</span>
              <span class="font-semibold text-gray-900 dark:text-white">{{ props.result.tracking_number }}</span>
            </div>

            <div class="flex justify-between">
              <span class="text-gray-500 dark:text-gray-400">Customer</span>
              <span class="font-semibold text-gray-900 dark:text-white">{{ props.result.customer_name }}</span>
            </div>

            <div class="flex justify-between">
              <span class="text-gray-500 dark:text-gray-400">Status</span>
              <span class="font-semibold text-gray-900 dark:text-white">{{ props.result.status }}</span>
            </div>
          </div>
        </template>

        <template v-else>
          <h2 class="text-xl font-bold text-gray-900 dark:text-white mb-2">
            No record found
          </h2>
          <p class="text-gray-500 dark:text-gray-400">
            Tracking number <span class="font-semibold">{{ props.query }}</span> was not found.
          </p>
        </template>
      </div>
    </div>
  </TrackingLayout>
</template>