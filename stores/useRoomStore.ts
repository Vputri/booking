import { defineStore } from 'pinia'
import type { Room } from '~/types'

export const useRoomStore = defineStore('room', () => {
  const rooms = ref<Room[]>([])

  // Initialize with sample data
  const initializeRooms = () => {
    const savedRooms = localStorage.getItem('rooms')
    if (savedRooms) {
      rooms.value = JSON.parse(savedRooms)
    } else {
      // Sample data
      rooms.value = [
        {
          id: '1',
          name: 'Meeting Room A',
          capacity: 8,
          floor: 1
        },
        {
          id: '2',
          name: 'Meeting Room B',
          capacity: 12,
          floor: 2
        },
        {
          id: '3',
          name: 'Conference Room',
          capacity: 20,
          floor: 3
        },
        {
          id: '4',
          name: 'Small Meeting Room',
          capacity: 4,
          floor: 1
        }
      ]
      saveToLocalStorage()
    }
  }

  const saveToLocalStorage = () => {
    localStorage.setItem('rooms', JSON.stringify(rooms.value))
  }

  // Tambahkan method getRoomById jika belum ada
  const getRoomById = (id: string) => {
    return rooms.value.find(room => room.id === id)
  }
  
  // Pastikan return statement menyertakan getRoomById
  return {
    rooms: readonly(rooms),
    initializeRooms,
    getRoomById
  }
})