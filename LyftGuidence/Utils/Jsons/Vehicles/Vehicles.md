/**
 
- GET /vehicles?lat={lat}&lng={lng}&type={car|bike|scooter}
→ Lista de vehículos disponibles cerca de la ubicación actual.
 
- POST /ride/request
→ Crear una solicitud de viaje (enviar origen, destino, tipo de vehículo).
 
- GET /ride/{id}
→ Obtener estado del viaje (pendiente, asignado, en camino, finalizado).
 
- POST /ride/{id}/cancel
→ Cancelar el viaje en curso.
 
- GET /ride/{id}/route
→ Obtener la ruta (lista de coordenadas) y tiempo estimado.
 
 **/
📁 Estructura recomendada en Xcode
Mocks/
 ├── vehicles_list.json
 ├── ride_request.json
 ├── ride_status.json
 ├── ride_cancel.json
 ├── ride_route.json
1️⃣ vehicles_list.json → GET /vehicles?lat=&lng=&type=
[
  {
    "id": "veh123",
    "type": "car",
    "lat": 37.7749,
    "lng": -122.4194,
    "eta": 3
  },
  {
    "id": "veh456",
    "type": "scooter",
    "lat": 37.7751,
    "lng": -122.4189,
    "eta": 1
  }
]
✅ Casos a practicar:
Mostrar vehículos en mapa.
Filtrar por tipo (car, bike, scooter).
Mostrar ETA en minutos al usuario.
2️⃣ ride_request.json → POST /ride/request
{
  "rideId": "ride789",
  "status": "pending",
  "pickup": { "lat": 37.7749, "lng": -122.4194 },
  "dropoff": { "lat": 37.7840, "lng": -122.4090 },
  "vehicleType": "car",
  "driver": null,
  "eta_minutes": null
}
✅ Casos a practicar:
Crear solicitud de viaje.
Validar tipo de vehículo y coordenadas.
Mostrar feedback “Buscando conductor...”.
3️⃣ ride_status.json → GET /ride/{id}
{
  "rideId": "ride789",
  "status": "assigned",
  "pickup": { "lat": 37.7749, "lng": -122.4194 },
  "dropoff": { "lat": 37.7840, "lng": -122.4090 },
  "vehicleType": "car",
  "driver": {
    "id": "driver101",
    "name": "Jorge",
    "vehicle": "Toyota Prius",
    "lat": 37.7760,
    "lng": -122.4180
  },
  "eta_minutes": 5
}
✅ Casos a practicar:
Mostrar conductor asignado.
Actualizar UI según status: pending, assigned, on_the_way, completed.
4️⃣ ride_cancel.json → POST /ride/{id}/cancel
{
  "rideId": "ride789",
  "status": "cancelled",
  "cancelReason": "user_request"
}
✅ Casos a practicar:
Mostrar mensaje de cancelación.
Validar que viaje no puede ser cancelado si ya está completed.

5️⃣ ride_route.json → GET /ride/{id}/route
{
  "rideId": "ride789",
  "route": [
    { "lat": 37.7749, "lng": -122.4194 },
    { "lat": 37.7760, "lng": -122.4180 },
    { "lat": 37.7840, "lng": -122.4090 }
  ],
  "eta_minutes": 12,
  "distance_km": 5.3
}

✅ Casos a practicar:
Mostrar ruta en MapKit.
Calcular y mostrar ETA y distancia.
Animar vehículo en mapa según ubicación.
🔑 Recomendaciones de práctica
Simula todo el flujo de un viaje:
Buscar vehículos → Solicitar viaje → Ver conductor asignado → Ruta → Cancelar/Completar.
Estados de UI:
pending, assigned, on_the_way, completed, cancelled.

Tests y Mocking:
Leer cada .json con Bundle.main.url(forResource:).
Simular async/await y errores de red.
