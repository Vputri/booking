export interface Room {
  id: string
  name: string
  capacity: number
  floor: number
}

export interface Booking {
  id: string
  roomId: string
  userName: string
  date: string
  startTime: string
  endTime: string
}

export interface BookingFormData {
  userName: string
  date: string
  startTime: string
  endTime: string
}