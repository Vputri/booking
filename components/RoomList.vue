<template>
  <div class="space-y-6">
    <!-- Header Section -->
    <div class="text-center">
      <h2 class="text-3xl font-bold bg-gradient-to-r from-gray-900 to-gray-700 bg-clip-text text-transparent mb-2">
        Daftar Ruang Meeting
      </h2>
      <p class="text-gray-600 max-w-2xl mx-auto">
        Pilih ruang meeting yang sesuai dengan kebutuhan Anda. Semua ruang dilengkapi dengan fasilitas modern.
      </p>
    </div>

    <!-- Rooms Grid -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
      <div 
        v-for="(room, index) in roomStore.rooms" 
        :key="room.id"
        class="group bg-white rounded-2xl shadow-md hover:shadow-xl transition-all duration-300 overflow-hidden border border-gray-100 hover:border-blue-200 hover:-translate-y-1"
        :style="{ animationDelay: `${index * 100}ms` }"
      >
        <!-- Room Header -->
        <div class="bg-gradient-to-r from-blue-500 to-indigo-600 p-4 text-white relative overflow-hidden">
          <div class="absolute top-0 right-0 w-20 h-20 bg-white/10 rounded-full -translate-y-10 translate-x-10"></div>
          <div class="relative z-10">
            <h3 class="text-xl font-bold mb-1">{{ room.name }}</h3>
            <div class="flex items-center text-blue-100">
              <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
              </svg>
              <span class="text-sm">{{ room.floor }}</span>
            </div>
          </div>
        </div>

        <!-- Room Details -->
        <div class="p-6">
          <div class="space-y-4">
            <!-- Capacity -->
            <div class="flex items-center justify-between">
              <div class="flex items-center text-gray-600">
                <div class="w-10 h-10 bg-blue-50 rounded-full flex items-center justify-center mr-3">
                  <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"></path>
                  </svg>
                </div>
                <div>
                  <p class="text-sm font-medium text-gray-900">Kapasitas</p>
                  <p class="text-xs text-gray-500">Maksimal peserta</p>
                </div>
              </div>
              <div class="text-right">
                <p class="text-2xl font-bold text-blue-600">{{ room.capacity }}</p>
                <p class="text-xs text-gray-500">orang</p>
              </div>
            </div>

            <!-- Features -->
            <div class="pt-4 border-t border-gray-100">
              <div class="flex flex-wrap gap-2">
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                  ✓ Proyektor
                </span>
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                  ✓ WiFi
                </span>
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-purple-100 text-purple-800">
                  ✓ AC
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-if="roomStore.rooms.length === 0" class="text-center py-12">
      <div class="w-24 h-24 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-12 h-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
        </svg>
      </div>
      <h3 class="text-lg font-medium text-gray-900 mb-2">Belum ada ruang tersedia</h3>
      <p class="text-gray-500">Ruang meeting akan ditampilkan di sini setelah ditambahkan.</p>
    </div>
  </div>
</template>

<script setup lang="ts">
const roomStore = useRoomStore()

onMounted(() => {
  roomStore.initializeRooms()
})
</script>

<style scoped>
@keyframes slideInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.group {
  animation: slideInUp 0.6s ease-out forwards;
}
</style>