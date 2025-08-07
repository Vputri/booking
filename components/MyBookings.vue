<template>
  <div class="space-y-6">
    <!-- Header Section -->
    <div class="text-center">
      <h2 class="text-3xl font-bold bg-gradient-to-r from-gray-900 to-gray-700 bg-clip-text text-transparent mb-2">
        Booking Saya
      </h2>
      <p class="text-gray-600 max-w-2xl mx-auto">
        Kelola dan lihat semua booking ruang meeting Anda.
      </p>
    </div>
    
    <!-- Filter Section -->
    <div class="bg-white rounded-2xl shadow-lg p-6 border border-gray-100">
      <div class="flex items-center space-x-3 mb-4">
        <div class="w-12 h-12 bg-blue-100 rounded-xl flex items-center justify-center">
          <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.414A1 1 0 013 6.707V4z"></path>
          </svg>
        </div>
        <div>
          <h3 class="text-lg font-semibold text-gray-900">
            Filter Booking
          </h3>
          <p class="text-sm text-gray-500">Filter booking berdasarkan kriteria tertentu</p>
        </div>
      </div>
      
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <!-- Filter Nama Pengguna -->
        <div>
          <label for="userName" class="block text-sm font-medium text-gray-700 mb-2">
            Nama Pengguna
          </label>
          <input 
            id="userName"
            v-model="filters.userName"
            type="text"
            placeholder="Semua pengguna"
            class="w-full border-2 border-gray-200 rounded-xl px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
          >
        </div>
        
        <!-- Filter Tanggal -->
        <div>
          <label for="filterDate" class="block text-sm font-medium text-gray-700 mb-2">
            Tanggal
          </label>
          <input 
            id="filterDate"
            v-model="filters.date"
            type="date"
            class="w-full border-2 border-gray-200 rounded-xl px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
          >
        </div>
        
        <!-- Filter Ruangan -->
        <div>
          <label for="filterRoom" class="block text-sm font-medium text-gray-700 mb-2">
            Ruangan
          </label>
          <select 
            id="filterRoom"
            v-model="filters.roomId"
            class="w-full border-2 border-gray-200 rounded-xl px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
          >
            <option value="">Semua ruangan</option>
            <option v-for="room in roomStore.rooms" :key="room.id" :value="room.id">
              {{ room.name }}
            </option>
          </select>
        </div>
        
        <!-- Filter Jam -->
        <div>
          <label for="filterTime" class="block text-sm font-medium text-gray-700 mb-2">
            Jam Mulai
          </label>
          <input 
            id="filterTime"
            v-model="filters.startTime"
            type="time"
            class="w-full border-2 border-gray-200 rounded-xl px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-200"
          >
        </div>
      </div>
      
      <!-- Clear Filters Button -->
      <div class="mt-4 flex justify-end">
        <button 
          @click="clearFilters"
          class="px-4 py-2 text-gray-600 hover:text-gray-800 hover:bg-gray-100 rounded-lg transition-all duration-200"
        >
          Reset Filter
        </button>
      </div>
    </div>

    <!-- Booking Stats -->
    <div class="bg-white rounded-2xl shadow-lg p-6 border border-gray-100">
      <div class="flex items-center justify-between">
        <div>
          <h3 class="text-lg font-semibold text-gray-900">
            Total Booking: {{ filteredBookings.length }}
          </h3>
          <p class="text-sm text-gray-500">
            {{ filteredBookings.length === 0 ? 'Tidak ada booking ditemukan' : `Menampilkan ${filteredBookings.length} booking` }}
          </p>
        </div>
        <div class="text-right">
          <div class="text-2xl font-bold text-blue-600">{{ filteredBookings.length }}</div>
          <div class="text-xs text-gray-500">Booking</div>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-if="filteredBookings.length === 0" class="text-center py-12">
      <div class="w-24 h-24 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-12 h-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
        </svg>
      </div>
      <h3 class="text-xl font-semibold text-gray-900 mb-2">Tidak Ada Booking</h3>
      <p class="text-gray-600">Tidak ada booking ditemukan dengan filter yang dipilih</p>
    </div>

    <!-- Booking List -->
    <div v-if="filteredBookings.length > 0" class="space-y-4">
      <div 
        v-for="booking in filteredBookings" 
        :key="booking.id"
        class="bg-white rounded-2xl shadow-md border border-gray-100 overflow-hidden hover:shadow-lg transition-all duration-300"
      >
        <div class="p-6">
          <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
            <div class="flex-1">
              <div class="flex items-center space-x-3 mb-3">
                <div class="w-10 h-10 bg-blue-100 rounded-xl flex items-center justify-center">
                  <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                  </svg>
                </div>
                <h4 class="text-xl font-bold text-gray-900">{{ getRoomName(booking.roomId) }}</h4>
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                  Aktif
                </span>
              </div>
              
              <div class="grid grid-cols-1 sm:grid-cols-3 gap-3 text-sm text-gray-600">
                <div class="flex items-center space-x-2">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                  </svg>
                  <span>{{ formatDate(booking.date) }}</span>
                </div>
                <div class="flex items-center space-x-2">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                  </svg>
                  <span>{{ booking.startTime }} - {{ booking.endTime }}</span>
                </div>
                <div class="flex items-center space-x-2">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                  </svg>
                  <span>{{ booking.userName }}</span>
                </div>
              </div>
            </div>
            
            <button 
              @click="openCancelModal(booking)"
              class="w-full sm:w-auto px-6 py-3 bg-red-600 text-white rounded-xl hover:bg-red-700 transition-all duration-200 transform hover:scale-105 font-medium"
            >
              Batalkan Booking
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Cancel Confirmation Modal -->
    <div v-if="showCancelModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full mx-4 transform transition-all duration-300">
        <div class="p-6">
          <!-- Modal Header -->
          <div class="flex items-center justify-center mb-4">
            <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center">
              <svg class="w-8 h-8 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z"></path>
              </svg>
            </div>
          </div>
          
          <!-- Modal Content -->
          <div class="text-center mb-6">
            <h3 class="text-xl font-bold text-gray-900 mb-2">Konfirmasi Pembatalan</h3>
            <p class="text-gray-600 mb-4">Apakah Anda yakin ingin membatalkan booking ini?</p>
            
            <div v-if="selectedBooking" class="bg-gray-50 rounded-xl p-4 text-left">
              <div class="space-y-2 text-sm">
                <div class="flex justify-between">
                  <span class="text-gray-600">Ruangan:</span>
                  <span class="font-medium text-gray-900">{{ getRoomName(selectedBooking.roomId) }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Tanggal:</span>
                  <span class="font-medium text-gray-900">{{ formatDate(selectedBooking.date) }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Waktu:</span>
                  <span class="font-medium text-gray-900">{{ selectedBooking.startTime }} - {{ selectedBooking.endTime }}</span>
                </div>
              </div>
            </div>
          </div>
          
          <!-- Modal Actions -->
          <div class="flex flex-col sm:flex-row gap-3">
            <button 
              @click="closeCancelModal"
              class="flex-1 px-6 py-3 border-2 border-gray-300 text-gray-700 rounded-xl hover:bg-gray-50 transition-all duration-200 font-medium"
            >
              Batal
            </button>
            <button 
              @click="confirmCancelBooking"
              class="flex-1 px-6 py-3 bg-red-600 text-white rounded-xl hover:bg-red-700 transition-all duration-200 font-medium"
            >
              Ya, Batalkan
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { Booking } from '~/types'

const roomStore = useRoomStore()
const bookingStore = useBookingStore()

const showCancelModal = ref(false)
const selectedBooking = ref<Booking | null>(null)

// Filter state
const filters = reactive({
  userName: '',
  date: '',
  roomId: '',
  startTime: ''
})

// Computed untuk semua booking dengan filter
const filteredBookings = computed(() => {
  // Buat copy dari readonly array agar bisa di-sort
  let bookings = [...bookingStore.bookings]
  
  // Filter berdasarkan nama pengguna
  if (filters.userName.trim()) {
    bookings = bookings.filter(booking => 
      booking.userName.toLowerCase().includes(filters.userName.toLowerCase())
    )
  }
  
  // Filter berdasarkan tanggal
  if (filters.date) {
    bookings = bookings.filter(booking => booking.date === filters.date)
  }
  
  // Filter berdasarkan ruangan
  if (filters.roomId) {
    bookings = bookings.filter(booking => booking.roomId === filters.roomId)
  }
  
  // Filter berdasarkan jam mulai
  if (filters.startTime) {
    bookings = bookings.filter(booking => booking.startTime === filters.startTime)
  }
  
  // Sort berdasarkan tanggal dan waktu
  return bookings.sort((a, b) => {
    const dateA = new Date(`${a.date}T${a.startTime}`)
    const dateB = new Date(`${b.date}T${b.startTime}`)
    return dateA.getTime() - dateB.getTime()
  })
})

const getRoomName = (roomId: string) => {
  const room = roomStore.getRoomById(roomId)
  return room ? room.name : 'Unknown Room'
}

const formatDate = (dateString: string) => {
  const date = new Date(dateString)
  return date.toLocaleDateString('id-ID', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const clearFilters = () => {
  filters.userName = ''
  filters.date = ''
  filters.roomId = ''
  filters.startTime = ''
}

const openCancelModal = (booking: Booking) => {
  selectedBooking.value = booking
  showCancelModal.value = true
}

const closeCancelModal = () => {
  showCancelModal.value = false
  selectedBooking.value = null
}

const confirmCancelBooking = () => {
  if (selectedBooking.value) {
    bookingStore.cancelBooking(selectedBooking.value.id)
    closeCancelModal()
  }
}

// Inisialisasi data saat komponen dimuat
onMounted(() => {
  bookingStore.initializeBookings()
  roomStore.initializeRooms()
})
</script>