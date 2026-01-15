# 📁 Estructura de Mocks para Shuttle

Guía de organización de archivos `.json` dentro de tu proyecto Xcode.

---

## 📂 Carpeta `Mocks/`

Mocks/
├── shuttle_book.json
├── shuttle_status.json
├── shuttle_passengers.json

---

## 1. `shuttle_book.json` → Reserva inicial

```json
{
  "reservationId": "res789",
  "shuttleId": "shut456",
  "status": "confirmed",
  "pickup": {
    "hotel": "Hotel California",
    "lat": 37.7755,
    "lng": -122.4185,
    "time": "2025-09-25T08:30:00Z"
  },
  "dropoff": {
    "airport": "SFO",
    "lat": 37.6152,
    "lng": -122.3899
  },
  "seats_reserved": 2
}
✅ Casos a practicar
Mostrar confirmación de la reserva en la UI.
Formatear la fecha (pickup.time) en estilo localizable (DateFormatter).
Validar que seats_reserved no supere seats_total (simulado en otro mock).
2. shuttle_status.json → Estado del viaje
{
  "shuttleId": "shut456",
  "status": "en_route",
  "currentLocation": {
    "lat": 37.7800,
    "lng": -122.4200
  },
  "eta_minutes": 15,
  "pickupLocation": {
    "hotelId": "hotel123",
    "name": "Hotel California",
    "lat": 37.7755,
    "lng": -122.4185
  },
  "route": [
    { "lat": 37.7755, "lng": -122.4185 },
    { "lat": 37.7800, "lng": -122.4200 },
    { "lat": 37.6152, "lng": -122.3899 }
  ]
}
✅ Casos a practicar
Mostrar el shuttle en un MapKit con ruta dibujada.
Cambiar UI dependiendo del status (waiting, en_route, arrived, completed).
Simular polling (recarga del JSON cada X segundos) para “tracking en vivo”.
3. shuttle_passengers.json → Lista de pasajeros
{
  "shuttleId": "shut456",
  "passengers": [
    { "id": "guest77", "name": "Alice", "room": 201 },
    { "id": "guest88", "name": "Bob", "room": 305 }
  ],
  "seats_total": 12,
  "seats_taken": 2
}
✅ Casos a practicar
Mostrar lista en una List con nombre + habitación.
Mostrar progreso de ocupación (seats_taken / seats_total) con un ProgressView.
Validar estados límite (0 pasajeros, shuttle lleno).
🎯 Qué deberías practicar para tu prueba de Lyft
Networking Layer
Leer JSON local con Bundle.main.url(forResource:).
Simular async/await con delays para representar llamadas reales.
Modelado de datos
Definir struct ShuttleReservation, ShuttleStatus, Passenger con Codable.
Manejar enums como status: "confirmed" | "en_route" | "completed".
UI dinámica
MapKit para la ruta.
Diferentes vistas para reserva confirmada vs tracking vs pasajeros.
Usar @State y @Published para refrescar datos.
Errores y estados
JSON vacío → mostrar "No passengers yet".
status desconocido → fallback genérico.
Simular error de red con un mock .json mal formado.
Arquitectura
Separar capa de datos (Repository / DataSource) de la UI (ViewModel).
Tests con XCTest cargando los mocks desde los archivos.
👉 Si dominas esto con los mocks, vas a poder demostrar en tu prueba que sabes:
consumir APIs,
modelar datos,
renderizar en UI dinámica,
y manejar estados de red.

---
