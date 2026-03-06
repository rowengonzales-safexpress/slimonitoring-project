<script setup>
import { ref } from 'vue'
import { router, Head } from '@inertiajs/vue3'
import TrackingLayout from '@/Layouts/TrackingLayout.vue'

const props = defineProps({
  trackings: { type: Array, default: () => [] }
})

const form = ref({
  id: null,
  tracking_number: '',
  customer_name: '',
  status: ''
})

function submit() {
  const payload = {
    tracking_number: form.value.tracking_number,
    customer_name: form.value.customer_name,
    status: form.value.status
  }

  if (!form.value.id) {
    router.post('/tracking/manage', payload, {
      onSuccess: () => resetForm()
    })
    return
  }

  router.put(`/tracking/manage/${form.value.id}`, payload, {
    onSuccess: () => resetForm()
  })
}

function edit(t) {
  form.value = {
    id: t.id,
    tracking_number: t.tracking_number,
    customer_name: t.customer_name,
    status: t.status
  }
}

function remove(id) {
  if (!id) {
    console.error('Blocked delete: invalid id', id)
    return
  }

  if (!confirm('Delete this tracking?')) return

  router.delete(`/tracking/manage/${id}`, {
    preserveScroll: true
  })
}

function resetForm() {
  form.value = {
    id: null,
    tracking_number: '',
    customer_name: '',
    status: ''
  }
}
</script>

<template>
  <Head title="Tracking Management" />

  <TrackingLayout>
    <div class="space-y-6">
      <div class="bg-gradient-to-r from-blue-600 via-purple-600 to-indigo-600 rounded-2xl p-6 text-white shadow-2xl">
        <h1 class="text-3xl font-bold mb-2">Tracking Management</h1>
        <p class="text-blue-100">Create, update, and manage shipments from one place.</p>
      </div>

      <div class="bg-white dark:bg-gray-800 rounded-2xl shadow-lg border border-gray-100 dark:border-gray-700 p-6">
        <form @submit.prevent="submit" class="space-y-4">
          <input
            v-model="form.tracking_number"
            placeholder="Tracking Number"
            class="w-full p-3 rounded-xl bg-gray-50 dark:bg-gray-900 border border-gray-200 dark:border-gray-700 text-gray-900 dark:text-white"
          />
          <input
            v-model="form.customer_name"
            placeholder="Customer Name"
            class="w-full p-3 rounded-xl bg-gray-50 dark:bg-gray-900 border border-gray-200 dark:border-gray-700 text-gray-900 dark:text-white"
          />
          <input
            v-model="form.status"
            placeholder="Status"
            class="w-full p-3 rounded-xl bg-gray-50 dark:bg-gray-900 border border-gray-200 dark:border-gray-700 text-gray-900 dark:text-white"
          />

          <div class="flex gap-2">
            <button
              type="submit"
              class="bg-blue-600 hover:bg-blue-500 text-white px-4 py-2 rounded-lg"
            >
              {{ form.id ? 'Update Tracking' : 'Add Tracking' }}
            </button>

            <button
              v-if="form.id"
              type="button"
              @click="resetForm"
              class="bg-gray-700 hover:bg-gray-600 text-white px-4 py-2 rounded-lg"
            >
              Cancel
            </button>
          </div>
        </form>
      </div>

      <div class="bg-white dark:bg-gray-800 rounded-2xl shadow-lg border border-gray-100 dark:border-gray-700 overflow-hidden">
        <table class="w-full">
          <thead class="bg-gray-100 dark:bg-gray-700">
            <tr>
              <th class="p-4 text-left text-gray-900 dark:text-white">Tracking No</th>
              <th class="p-4 text-left text-gray-900 dark:text-white">Customer</th>
              <th class="p-4 text-left text-gray-900 dark:text-white">Status</th>
              <th class="p-4 text-left text-gray-900 dark:text-white">Actions</th>
            </tr>
          </thead>

          <tbody>
            <tr
              v-for="t in props.trackings"
              :key="t.id"
              class="border-t border-gray-200 dark:border-gray-700"
            >
              <td class="p-4 text-gray-900 dark:text-white">{{ t.tracking_number }}</td>
              <td class="p-4 text-gray-900 dark:text-white">{{ t.customer_name }}</td>
              <td class="p-4 text-gray-900 dark:text-white">{{ t.status }}</td>
              <td class="p-4">
                <div class="flex gap-3">
                  <button
                    type="button"
                    @click.stop.prevent="edit(t)"
                    class="text-blue-500 hover:text-blue-400"
                  >
                    Update
                  </button>

                  <button
                    type="button"
                    @click.stop.prevent="remove(t.id)"
                    class="text-red-500 hover:text-red-400"
                  >
                    Delete
                  </button>
                </div>
              </td>
            </tr>

            <tr v-if="props.trackings.length === 0">
              <td colspan="4" class="p-6 text-center text-gray-500 dark:text-gray-400">
                No records yet.
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </TrackingLayout>
</template>