# create or update admin user
admin = User.find_or_initialize_by(email: 'admin@example.com')
admin.assign_attributes(
  name: 'Admin',
  surname: 'Surname',
  role: 'administrator',
  national_id: 'ADMIN001',
  phone: '355-456-7890'
)
admin.password = 'admin123@...'
admin.password_confirmation = 'admin123@...'
admin.save!

# create or update individual user
individual = User.find_or_initialize_by(email: 'user@example.com')
individual.assign_attributes(
  name: 'User',
  surname: 'Surname',
  role: 'individual',
  national_id: 'USER001',
  date_of_birth: Date.new(2001, 3, 25),
  phone: '355-123-4567'
)
individual.password = 'user123@...'
individual.password_confirmation = 'user123@...'
individual.save!

# reset individual's vehicles and create two
individual.vehicles.destroy_all

vehicle1 = Vehicle.create!(
  user: individual,
  plate_number: 'TR-7319',
  vehicle_type: 'Hatchback',
  make: 'Volkswagen Golf 7',
  year: 2020
)

vehicle2 = Vehicle.create!(
  user: individual,
  plate_number: 'DR-5624',
  vehicle_type: 'SUV',
  make: 'Hyundai Tucson',
  year: 2019
)

# reset notifications and build sample list
Notification.destroy_all

base_time = Time.current

notifications_data = [
  {
    subject: 'Night-time road marking works on Tirana Industrial Zone access',
    body: 'Lane markings refresh next week. Works 22:00–05:00. One lane open near Kashar. Follow signs.',
    published: true,
    created_at: base_time - 2.weeks
  },
  {
    subject: 'Weight limit for lorries on Durrës Bypass bridge',
    body: '7.5t limit for HGVs 12–26 Feb. Use Northern Ring Road of Durrës. Cars unaffected.',
    published: true,
    created_at: base_time - 10.days
  },
  {
    subject: 'Flashing amber rules at school zones in Tirana from 1 March',
    body: 'Treat flashing amber as prepare to stop. Fines apply if ignored near primary schools.',
    published: true,
    created_at: base_time - 3.days
  },
  {
    subject: 'Wildlife crossing signs on SH75 near Korçë',
    body: 'Deer and wild boar reported. New signs km 12–18. Slow down at dawn and dusk.',
    published: true,
    created_at: base_time - 1.day
  },
  {
    subject: 'Cyclist-only lane trial on Rruga e Dibrës, Tirana',
    body: 'Eastbound lane for bikes 07:00–19:00 weekdays. Trial runs six months.',
    published: false,
    created_at: base_time - 5.days
  },
  {
    subject: 'Fog warning and speed advice for SH8 near Llogara Pass',
    body: 'Signs will show lower speed in fog. Use lights if visibility under 100 m.',
    published: false,
    created_at: base_time - 8.days
  }
]


notifications_data.each do |data|
  attrs = data.except(:created_at)
  n = Notification.create!(attrs)
  n.update_columns(created_at: data[:created_at], updated_at: data[:created_at])
end

# create sample fines for vehicles
fine_base = Time.current

Fine.create!(
  vehicle: vehicle1,
  reason: 'Speeding',
  place: 'Tirane - Durres Highway',
  time_of_issue: fine_base - 10.days,
  amount: 100.00,
  payment_status: 'unpaid'
)

Fine.create!(
  vehicle: vehicle1,
  reason: 'Parking violation',
  place: 'Podgani Street',
  time_of_issue: fine_base - 3.days,
  amount: 50.00,
  payment_status: 'unpaid'
)

Fine.create!(
  vehicle: vehicle2,
  reason: 'Red light violation',
  place: 'Nene Tereza Square',
  time_of_issue: fine_base - 15.days,
  amount: 150.00,
  payment_status: 'paid'
)

puts "Seed data applied successfully!"
puts "Admin: admin@example.com / admin123@..."
puts "User:  user@example.com / user123@..."
