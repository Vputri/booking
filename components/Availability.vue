<template>
  <div class="space-y-6">
    <!-- Header Section -->
    <div class="text-center">
      <h2 class="text-3xl font-bold bg-gradient-to-r from-gray-900 to-gray-700 bg-clip-text text-transparent mb-2">
        Ketersediaan Ruang
      </h2>
      <p class="text-gray-600 max-w-2xl mx-auto">
        Pilih tanggal untuk melihat ketersediaan ruang meeting dan lakukan booking.
      </p>
    </div>
    
    <!-- Date Picker Card -->
    <div class="bg-white rounded-2xl shadow-lg p-6 border border-gray-100">
      <div class="flex flex-col sm:flex-row items-start sm:items-center gap-4">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-blue-100 rounded-xl flex items-center justify-center">
            <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
            </svg>
          </div>
          <div>
            <label for="date-picker" class="block text-lg font-semibold text-gray-900">
              Pilih Tanggal
            </label>
            <p class="text-sm text-gray-500">Pilih tanggal untuk melihat ketersediaan</p>
          </div>
        </div>
        <div class="flex-1 max-w-xs">
          <input 
            id="date-picker"
            v-model="selectedDate"
            type="date"
            :min="today"
            class="w-full border-2 border-gray-200 rounded-xl px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
          >
        </div>
      </div>
    </div>

    <!-- Rooms Availability -->
    <div v-if="selectedDate" class="space-y-4">
      <!-- Header dengan status legend yang responsif -->
      <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
        <h3 class="text-xl font-semibold text-gray-900">
          Ketersediaan untuk {{ formatSelectedDate }}
        </h3>
        <!-- Status legend - di bawah pada mobile -->
        <div class="flex items-center justify-center sm:justify-end space-x-4 text-sm">
          <div class="flex items-center space-x-1">
            <div class="w-3 h-3 bg-green-500 rounded-full"></div>
            <span class="text-gray-600">Tersedia</span>
          </div>
          <div class="flex items-center space-x-1">
            <div class="w-3 h-3 bg-red-500 rounded-full"></div>
            <span class="text-gray-600">Terboking</span>
          </div>
        </div>
      </div>

      <div class="grid gap-4">
        <div 
          v-for="room in roomStore.rooms" 
          :key="room.id"
          class="bg-white rounded-2xl shadow-md border border-gray-100 overflow-hidden hover:shadow-lg transition-all duration-300"
        >
          <!-- Room Header -->
          <div class="p-4 sm:p-6 border-b border-gray-100">
            <div class="flex flex-col gap-4">
              <!-- Room title dan status -->
              <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                <div class="flex-1">
                  <div class="flex flex-col sm:flex-row sm:items-center gap-2 sm:gap-3 mb-2">
                    <h4 class="text-xl font-bold text-gray-900">{{ room.name }}</h4>
                    <span :class="[
                      'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium self-start',
                      isRoomAvailable(room.id) 
                        ? 'bg-green-100 text-green-800' 
                        : 'bg-red-100 text-red-800'
                    ]">
                      {{ isRoomAvailable(room.id) ? 'Tersedia' : 'Terboking' }}
                    </span>
                  </div>
                  <!-- Room details dengan layout mobile yang lebih baik -->
                  <div class="flex flex-col sm:flex-row sm:items-center gap-2 sm:gap-4 text-sm text-gray-600">
                    <div class="flex items-center space-x-1">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                      </svg>
                      <span>{{ room.floor }}</span>
                    </div>
                    <div class="flex items-center space-x-1">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"></path>
                      </svg>
                      <span>{{ room.capacity }} orang</span>
                    </div>
                  </div>
                </div>
                <!-- Button dengan full width pada mobile -->
                <button 
                  @click="openBookingForm(room.id)"
                  :disabled="!isRoomAvailable(room.id)"
                  :class="[
                    'w-full sm:w-auto px-6 py-3 rounded-xl font-medium transition-all duration-200 transform hover:scale-105',
                    isRoomAvailable(room.id)
                      ? 'bg-gradient-to-r from-blue-600 to-indigo-600 text-white shadow-lg shadow-blue-500/25 hover:shadow-xl hover:shadow-blue-500/30'
                      : 'bg-gray-100 text-gray-400 cursor-not-allowed'
                  ]"
                >
                  {{ isRoomAvailable(room.id) ? 'Book Sekarang' : 'Tidak Tersedia' }}
                </button>
              </div>
            </div>
          </div>
          
          <!-- Booking Schedule -->
          <div class="p-6">
            <h5 class="font-semibold text-gray-900 mb-3 flex items-center">
              <svg class="w-5 h-5 mr-2 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
              </svg>
              Jadwal Booking
            </h5>
            
            <div v-if="getRoomBookings(room.id).length === 0" class="text-center py-8">
              <div class="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-3">
                <svg class="w-8 h-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
              </div>
              <p class="text-green-600 font-medium">Tersedia sepanjang hari</p>
              <p class="text-sm text-gray-500 mt-1">Ruang ini belum ada booking untuk tanggal ini</p>
            </div>
            
            <div v-else class="space-y-3">
              <div 
                v-for="booking in getRoomBookings(room.id)" 
                :key="booking.id"
                class="flex items-center justify-between p-4 bg-red-50 border border-red-100 rounded-xl"
              >
                <div class="flex items-center space-x-3">
                  <div class="w-10 h-10 bg-red-100 rounded-full flex items-center justify-center">
                    <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium text-red-900">{{ booking.userName }}</p>
                    <p class="text-sm text-red-700">{{ booking.startTime }} - {{ booking.endTime }}</p>
                  </div>
                </div>
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-red-100 text-red-800">
                  Terboking
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-else class="text-center py-12">
      <div class="w-24 h-24 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-12 h-12 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
        </svg>
      </div>
      <h3 class="text-lg font-medium text-gray-900 mb-2">Pilih Tanggal</h3>
      <p class="text-gray-500">Pilih tanggal di atas untuk melihat ketersediaan ruang meeting.</p>
    </div>
  </div>
</template>

<script setup lang="ts">
const roomStore = useRoomStore()
const bookingStore = useBookingStore()

const selectedDate = ref('')
const today = new Date().toISOString().split('T')[0]

const emit = defineEmits<{
  openBookingForm: [roomId: string, date: string]
}>()

const formatSelectedDate = computed(() => {
  if (!selectedDate.value) return ''
  const date = new Date(selectedDate.value)
  return date.toLocaleDateString('id-ID', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
})

const getRoomBookings = (roomId: string) => {
  if (!selectedDate.value) return []
  return bookingStore.getBookingsByRoom(roomId, selectedDate.value)
}

const isRoomAvailable = (roomId: string) => {
  const bookings = getRoomBookings(roomId)
  return bookings.length === 0 || hasAvailableSlots(bookings)
}

const hasAvailableSlots = (bookings: any[]) => {
  return bookings.length < 8
}

const openBookingForm = (roomId: string) => {
  emit('openBookingForm', roomId, selectedDate.value)
}

onMounted(() => {
  roomStore.initializeRooms()
  bookingStore.initializeBookings()
  selectedDate.value = today
})
</script>