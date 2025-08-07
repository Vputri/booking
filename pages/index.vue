<template>
  <div class="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100">
    <!-- Header dengan design yang lebih modern -->
    <header class="bg-white/80 backdrop-blur-md shadow-lg border-b border-white/20 sticky top-0 z-40">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4 sm:py-6">
          <div class="flex items-center space-x-3">
            <div class="w-10 h-10 bg-gradient-to-r from-blue-600 to-indigo-600 rounded-xl flex items-center justify-center">
              <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
              </svg>
            </div>
            <h1 class="text-xl sm:text-2xl lg:text-3xl font-bold bg-gradient-to-r from-gray-900 to-gray-700 bg-clip-text text-transparent">
              Mini Booking System
            </h1>
          </div>
          
          <!-- Hamburger Menu Button (Mobile) -->
          <button 
            @click="toggleMobileMenu"
            class="md:hidden p-2 rounded-lg hover:bg-white/60 transition-colors duration-200"
            :class="{ 'bg-white/60': isMobileMenuOpen }"
          >
            <svg class="w-6 h-6 text-gray-700" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path 
                v-if="!isMobileMenuOpen"
                stroke-linecap="round" 
                stroke-linejoin="round" 
                stroke-width="2" 
                d="M4 6h16M4 12h16M4 18h16"
              />
              <path 
                v-else
                stroke-linecap="round" 
                stroke-linejoin="round" 
                stroke-width="2" 
                d="M6 18L18 6M6 6l12 12"
              />
            </svg>
          </button>
          
          <!-- Desktop Navigation -->
          <nav class="hidden md:flex gap-2">
            <button 
              v-for="tab in tabs" 
              :key="tab.id"
              @click="activeTab = tab.id"
              :class="[
                'px-4 py-2 rounded-full font-medium transition-all duration-300 text-sm lg:text-base',
                'hover:scale-105 transform',
                activeTab === tab.id 
                  ? 'bg-gradient-to-r from-blue-600 to-indigo-600 text-white shadow-lg shadow-blue-500/25' 
                  : 'text-gray-600 hover:text-gray-900 hover:bg-white/60 bg-white/30'
              ]"
            >
              <span class="flex items-center space-x-2">
                <component :is="tab.icon" class="w-4 h-4" />
                <span>{{ tab.label }}</span>
              </span>
            </button>
          </nav>
        </div>
        
        <!-- Mobile Navigation Menu -->
        <Transition
          enter-active-class="transition-all duration-300 ease-out"
          enter-from-class="opacity-0 transform -translate-y-2"
          enter-to-class="opacity-100 transform translate-y-0"
          leave-active-class="transition-all duration-200 ease-in"
          leave-from-class="opacity-100 transform translate-y-0"
          leave-to-class="opacity-0 transform -translate-y-2"
        >
          <div v-if="isMobileMenuOpen" class="md:hidden pb-4 border-t border-white/20 mt-4 pt-4">
            <nav class="flex flex-col space-y-2">
              <button 
                v-for="tab in tabs" 
                :key="tab.id"
                @click="selectTab(tab.id)"
                :class="[
                  'w-full px-4 py-3 rounded-xl font-medium transition-all duration-300 text-left',
                  'hover:scale-[1.02] transform',
                  activeTab === tab.id 
                    ? 'bg-gradient-to-r from-blue-600 to-indigo-600 text-white shadow-lg shadow-blue-500/25' 
                    : 'text-gray-600 hover:text-gray-900 hover:bg-white/60 bg-white/30'
                ]"
              >
                <span class="flex items-center space-x-3">
                  <component :is="tab.icon" class="w-5 h-5" />
                  <span class="text-base">{{ tab.label }}</span>
                </span>
              </button>
            </nav>
          </div>
        </Transition>
      </div>
    </header>

    <!-- Main content dengan animasi -->
    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">
      <Transition 
        name="fade" 
        mode="out-in"
        enter-active-class="transition-all duration-300 ease-out"
        enter-from-class="opacity-0 transform translate-y-4"
        enter-to-class="opacity-100 transform translate-y-0"
        leave-active-class="transition-all duration-200 ease-in"
        leave-from-class="opacity-100 transform translate-y-0"
        leave-to-class="opacity-0 transform translate-y-4"
      >
        <div v-if="activeTab === 'rooms'" key="rooms">
          <RoomList />
        </div>
        
        <div v-else-if="activeTab === 'availability'" key="availability">
          <Availability @open-booking-form="openBookingForm" />
        </div>
        
        <div v-else-if="activeTab === 'bookings'" key="bookings">
          <MyBookings />
        </div>
      </Transition>
    </main>

    <!-- Booking Form Modal -->
    <BookingForm 
      :is-open="bookingFormOpen"
      :room-id="selectedRoomId"
      :date="selectedDate"
      @close="closeBookingForm"
      @success="onBookingSuccess"
    />

    <!-- Success Toast -->
    <Transition
      enter-active-class="transition-all duration-300 ease-out"
      enter-from-class="opacity-0 transform translate-y-2 scale-95"
      enter-to-class="opacity-100 transform translate-y-0 scale-100"
      leave-active-class="transition-all duration-200 ease-in"
      leave-from-class="opacity-100 transform translate-y-0 scale-100"
      leave-to-class="opacity-0 transform translate-y-2 scale-95"
    >
      <div v-if="showSuccessToast" class="fixed top-4 right-4 z-50">
        <div class="bg-green-500 text-white px-6 py-3 rounded-lg shadow-lg flex items-center space-x-2">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
          </svg>
          <span>Booking berhasil!</span>
        </div>
      </div>
    </Transition>
    
    <!-- Mobile Menu Overlay -->
    <Transition
      enter-active-class="transition-opacity duration-300 ease-out"
      enter-from-class="opacity-0"
      enter-to-class="opacity-100"
      leave-active-class="transition-opacity duration-200 ease-in"
      leave-from-class="opacity-100"
      leave-to-class="opacity-0"
    >
      <div 
        v-if="isMobileMenuOpen" 
        @click="closeMobileMenu"
        class="fixed inset-0 bg-black/20 backdrop-blur-sm z-30 md:hidden"
      ></div>
    </Transition>
  </div>
</template>

<script setup lang="ts">
const activeTab = ref('rooms')
const bookingFormOpen = ref(false)
const selectedRoomId = ref<string | null>(null)
const selectedDate = ref('')
const showSuccessToast = ref(false)
const isMobileMenuOpen = ref(false)

// Icons untuk tabs
const HomeIcon = () => h('svg', { class: 'w-4 h-4', fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
  h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': '2', d: 'M3 7v10a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2H5a2 2 0 00-2-2z' })
])

const CalendarIcon = () => h('svg', { class: 'w-4 h-4', fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
  h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': '2', d: 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z' })
])

const BookmarkIcon = () => h('svg', { class: 'w-4 h-4', fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
  h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': '2', d: 'M5 5a2 2 0 012-2h10a2 2 0 012 2v16l-7-3.5L5 21V5z' })
])

const tabs = [
  { id: 'rooms', label: 'Daftar Ruang', icon: HomeIcon },
  { id: 'availability', label: 'Ketersediaan', icon: CalendarIcon },
  { id: 'bookings', label: 'Booking Saya', icon: BookmarkIcon }
]

const openBookingForm = (roomId: string, date: string) => {
  selectedRoomId.value = roomId
  selectedDate.value = date
  bookingFormOpen.value = true
}

const closeBookingForm = () => {
  bookingFormOpen.value = false
  selectedRoomId.value = null
  selectedDate.value = ''
}

const onBookingSuccess = () => {
  showSuccessToast.value = true
  setTimeout(() => {
    showSuccessToast.value = false
  }, 3000)
}

useHead({
  title: 'Mini Booking System',
  meta: [
    { name: 'description', content: 'Sistem booking ruang meeting sederhana' },
    { name: 'viewport', content: 'width=device-width, initial-scale=1' }
  ]
})

const toggleMobileMenu = () => {
  isMobileMenuOpen.value = !isMobileMenuOpen.value
}

const closeMobileMenu = () => {
  isMobileMenuOpen.value = false
}

const selectTab = (tabId: string) => {
  activeTab.value = tabId
  closeMobileMenu()
}

// Inisialisasi stores
const roomStore = useRoomStore()
const bookingStore = useBookingStore()

// Inisialisasi data dari localStorage saat aplikasi dimuat
onMounted(() => {
  roomStore.initializeRooms()
  bookingStore.initializeBookings()
})
</script>