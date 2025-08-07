import { defineStore } from 'pinia'
import type { Booking, BookingFormData } from '~/types'

export const useBookingStore = defineStore('booking', () => {
  const bookings = ref<Booking[]>([])

  const initializeBookings = () => {
    const savedBookings = localStorage.getItem('bookings')
    if (savedBookings) {
      bookings.value = JSON.parse(savedBookings)
    }
  }

  const saveToLocalStorage = () => {
    localStorage.setItem('bookings', JSON.stringify(bookings.value))
  }

  const addBooking = (roomId: string, formData: BookingFormData): boolean => {
    // Validate time conflict
    if (hasTimeConflict(roomId, formData.date, formData.startTime, formData.endTime)) {
      return false
    }

    // Validate future date/time
    if (!isFutureDateTime(formData.date, formData.startTime)) {
      return false
    }

    const newBooking: Booking = {
      id: Date.now().toString(),
      roomId,
      userName: formData.userName,
      date: formData.date,
      startTime: formData.startTime,
      endTime: formData.endTime
    }

    bookings.value.push(newBooking)
    saveToLocalStorage()
    return true
  }

  const cancelBooking = (bookingId: string) => {
    const index = bookings.value.findIndex(booking => booking.id === bookingId)
    if (index !== -1) {
      bookings.value.splice(index, 1)
      saveToLocalStorage()
    }
  }

  const getBookingsByDate = (date: string): Booking[] => {
    return bookings.value.filter(booking => booking.date === date)
  }

  const getBookingsByRoom = (roomId: string, date: string): Booking[] => {
    return bookings.value.filter(booking => 
      booking.roomId === roomId && booking.date === date
    )
  }

  const getUserBookings = (userName: string): Booking[] => {
    return bookings.value.filter(booking => booking.userName === userName)
  }

  const hasTimeConflict = (roomId: string, date: string, startTime: string, endTime: string): boolean => {
    const roomBookings = getBookingsByRoom(roomId, date)
    
    for (const booking of roomBookings) {
      if (isTimeOverlap(startTime, endTime, booking.startTime, booking.endTime)) {
        return true
      }
    }
    return false
  }

  const isTimeOverlap = (start1: string, end1: string, start2: string, end2: string): boolean => {
    return start1 < end2 && end1 > start2
  }

  const isFutureDateTime = (date: string, time: string): boolean => {
    const now = new Date()
    const bookingDateTime = new Date(`${date}T${time}`)
    return bookingDateTime > now
  }

  return {
    bookings: readonly(bookings),
    initializeBookings,
    addBooking,
    cancelBooking,
    getBookingsByDate,
    getBookingsByRoom,
    getUserBookings,
    hasTimeConflict
  }
})