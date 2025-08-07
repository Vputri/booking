<template>
  <!-- Modal Backdrop -->
  <Transition
    enter-active-class="transition-opacity duration-300 ease-out"
    enter-from-class="opacity-0"
    enter-to-class="opacity-100"
    leave-active-class="transition-opacity duration-200 ease-in"
    leave-from-class="opacity-100"
    leave-to-class="opacity-0"
  >
    <div v-if="isOpen" class="fixed inset-0 bg-black/60 backdrop-blur-sm flex items-center justify-center z-50 p-4">
      <!-- Modal Content -->
      <Transition
        enter-active-class="transition-all duration-300 ease-out"
        enter-from-class="opacity-0 transform scale-95 translate-y-4"
        enter-to-class="opacity-100 transform scale-100 translate-y-0"
        leave-active-class="transition-all duration-200 ease-in"
        leave-from-class="opacity-100 transform scale-100 translate-y-0"
        leave-to-class="opacity-0 transform scale-95 translate-y-4"
      >
        <div v-if="isOpen" class="bg-white rounded-2xl shadow-2xl w-full max-w-md mx-auto overflow-hidden max-h-[90vh] overflow-y-auto">
          <!-- Header -->
          <div class="bg-gradient-to-r from-blue-600 to-indigo-600 p-4 sm:p-6 text-white relative overflow-hidden">
            <div class="absolute top-0 right-0 w-32 h-32 bg-white/10 rounded-full -translate-y-16 translate-x-16"></div>
            <div class="relative z-10">
              <div class="flex items-center justify-between">
                <div class="flex items-center space-x-3">
                  <div class="w-10 h-10 bg-white/20 rounded-xl flex items-center justify-center">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                    </svg>
                  </div>
                  <h3 class="text-lg sm:text-xl font-bold">Booking Ruang Meeting</h3>
                </div>
                <button 
                  @click="closeForm"
                  class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center hover:bg-white/30 transition-colors"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                  </svg>
                </button>
              </div>
            </div>
          </div>

          <!-- Room Info dengan layout mobile yang diperbaiki -->
          <div v-if="selectedRoom" class="p-4 sm:p-6 bg-blue-50 border-b border-blue-100">
            <div class="flex items-start space-x-4">
              <div class="w-12 h-12 bg-blue-100 rounded-xl flex items-center justify-center flex-shrink-0">
                <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                </svg>
              </div>
              <div class="flex-1 min-w-0">
                <h4 class="font-bold text-gray-900 text-lg mb-2">{{ selectedRoom.name }}</h4>
                <!-- Mobile: Stack vertically dengan spacing yang lebih baik -->
                <div class="space-y-2 sm:space-y-0 sm:flex sm:items-center sm:space-x-4">
                  <div class="flex items-center space-x-1 text-sm text-gray-600">
                    <span>📍</span>
                    <span>{{ selectedRoom.floor }}</span>
                  </div>
                  <div class="flex items-center space-x-1 text-sm text-gray-600">
                    <span>👥</span>
                    <span>{{ selectedRoom.capacity }} orang</span>
                  </div>
                  <div class="flex items-center space-x-1 text-sm text-gray-600">
                    <span>📅</span>
                    <span>{{ formatDate(formData.date) }}</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Form dengan padding yang disesuaikan untuk mobile -->
          <form @submit.prevent="submitBooking" class="p-4 sm:p-6 space-y-4 sm:space-y-6">
            <!-- User Name -->
            <div>
              <label for="userName" class="block text-sm font-semibold text-gray-900 mb-2">
                Nama Pengguna
              </label>
              <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                  <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                  </svg>
                </div>
                <input 
                  id="userName"
                  v-model="formData.userName"
                  type="text"
                  required
                  class="w-full pl-10 pr-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
                  placeholder="Masukkan nama"
                >
              </div>
            </div>

            <!-- Time Selection -->
            <div class="grid grid-cols-2 gap-4">
              <div>
                <label for="startTime" class="block text-sm font-semibold text-gray-900 mb-2">
                  Waktu Mulai
                </label>
                <div class="relative">
                  <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                    </svg>
                  </div>
                  <input 
                    id="startTime"
                    v-model="formData.startTime"
                    type="time"
                    required
                    class="w-full pl-10 pr-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
                  >
                </div>
              </div>
              <div>
                <label for="endTime" class="block text-sm font-semibold text-gray-900 mb-2">
                  Waktu Selesai
                </label>
                <div class="relative">
                  <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                    </svg>
                  </div>
                  <input 
                    id="endTime"
                    v-model="formData.endTime"
                    type="time"
                    required
                    class="w-full pl-10 pr-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
                  >
                </div>
              </div>
            </div>

            <!-- Error Message -->
            <Transition
              enter-active-class="transition-all duration-300 ease-out"
              enter-from-class="opacity-0 transform -translate-y-2"
              enter-to-class="opacity-100 transform translate-y-0"
              leave-active-class="transition-all duration-200 ease-in"
              leave-from-class="opacity-100 transform translate-y-0"
              leave-to-class="opacity-0 transform -translate-y-2"
            >
              <div v-if="errorMessage" class="p-4 bg-red-50 border border-red-200 rounded-xl">
                <div class="flex items-center space-x-2">
                  <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                  </svg>
                  <p class="text-red-700 font-medium">{{ errorMessage }}</p>
                </div>
              </div>
            </Transition>

            <!-- Action Buttons -->
            <div class="flex space-x-3 pt-4">
              <button 
                type="submit"
                :disabled="isSubmitting"
                class="flex-1 bg-gradient-to-r from-blue-600 to-indigo-600 text-white py-3 px-6 rounded-xl font-semibold hover:from-blue-700 hover:to-indigo-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed transition-all duration-200 transform hover:scale-105"
              >
                <span v-if="!isSubmitting" class="flex items-center justify-center space-x-2">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  <span>Konfirmasi Booking</span>
                </span>
                <span v-else class="flex items-center justify-center space-x-2">
                  <svg class="animate-spin w-5 h-5" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  <span>Memproses...</span>
                </span>
              </button>
              <button 
                type="button"
                @click="closeForm"
                class="px-6 py-3 bg-gray-100 text-gray-700 rounded-xl font-semibold hover:bg-gray-200 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2 transition-all duration-200"
              >
                Batal
              </button>
            </div>
          </form>
        </div>
      </Transition>
    </div>
  </Transition>
</template>

<script setup lang="ts">
import type { BookingFormData } from '~/types'

const props = defineProps<{
  isOpen: boolean
  roomId: string | null
  date: string
}>()

const emit = defineEmits<{
  close: []
  success: []
}>()

const roomStore = useRoomStore()
const bookingStore = useBookingStore()

const formData = ref<BookingFormData>({
  userName: '',
  date: props.date,
  startTime: '',
  endTime: ''
})

const errorMessage = ref('')
const isSubmitting = ref(false)

const selectedRoom = computed(() => {
  return props.roomId ? roomStore.getRoomById(props.roomId) : null
})

const formatDate = (dateString: string) => {
  const date = new Date(dateString)
  return date.toLocaleDateString('id-ID', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

// Watch untuk update formData ketika props berubah
watch(() => props.date, (newDate) => {
  formData.value.date = newDate
}, { immediate: true })

watch(() => props.isOpen, (isOpen) => {
  if (isOpen) {
    // Reset form ketika modal dibuka
    formData.value = {
      userName: '',
      date: props.date,
      startTime: '',
      endTime: ''
    }
    errorMessage.value = ''
  }
})

const submitBooking = async () => {
  errorMessage.value = ''
  isSubmitting.value = true
  
  try {
    // Validate required fields
    if (!formData.value.userName.trim()) {
      errorMessage.value = 'Nama pengguna harus diisi'
      return
    }
    
    if (!formData.value.startTime || !formData.value.endTime) {
      errorMessage.value = 'Waktu mulai dan selesai harus diisi'
      return
    }

    // Validate time
    if (formData.value.startTime >= formData.value.endTime) {
      errorMessage.value = 'Waktu selesai harus lebih besar dari waktu mulai'
      return
    }

    // Validate minimum duration (30 minutes)
    const start = new Date(`2000-01-01T${formData.value.startTime}`)
    const end = new Date(`2000-01-01T${formData.value.endTime}`)
    const diffMinutes = (end.getTime() - start.getTime()) / (1000 * 60)
    
    if (diffMinutes < 30) {
      errorMessage.value = 'Durasi booking minimal 30 menit'
      return
    }

    if (!props.roomId) {
      errorMessage.value = 'Room ID tidak valid'
      return
    }

    // Simulate API call delay
    await new Promise(resolve => setTimeout(resolve, 1000))

    const success = bookingStore.addBooking(props.roomId, formData.value)
    
    if (success) {
      emit('success')
      closeForm()
    } else {
      errorMessage.value = 'Waktu yang dipilih bertabrakan dengan booking lain atau sudah lewat'
    }
  } catch (error) {
    errorMessage.value = 'Terjadi kesalahan saat menyimpan booking'
    console.error('Booking error:', error)
  } finally {
    isSubmitting.value = false
  }
}

const closeForm = () => {
  formData.value = {
    userName: '',
    date: props.date,
    startTime: '',
    endTime: ''
  }
  errorMessage.value = ''
  emit('close')
}
</script>