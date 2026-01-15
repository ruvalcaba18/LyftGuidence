/**

POST /trips
→ Crear un viaje ofrecido (conductor: origen, destino, plazas, hora).

GET /trips?lat={lat}&lng={lng}&radius=10
→ Buscar viajes disponibles cerca.

POST /trips/{id}/join
→ Pasajero solicita unirse a un viaje.

POST /trips/{id}/accept
→ Conductor acepta pasajero.

GET /trips/{id}
→ Detalles de viaje: pasajeros, ruta, costo dividido, estado.

POST /trips/{id}/complete
→ Marcar viaje como completado.

POST /messages
→ Enviar mensaje (chat) entre conductor y pasajero.

**/

📁 Estructura recomendada en Xcode
Mocks/
 ├── trips_create.json
 ├── trips_search.json
 ├── trips_join.json
 ├── trips_accept.json
 ├── trips_details.json
 ├── trips_complete.json
 ├── trips_messages.json

1️⃣ trips_create.json → POST /trips
{
  "tripId": "trip101",
  "driver": {
    "id": "user45",
    "name": "Ana",
    "vehicle": "Toyota Prius"
  },
  "origin": { "lat": 37.7749, "lng": -122.4194 },
  "destination": { "lat": 37.8040, "lng": -122.2711 },
  "status": "waiting_for_passengers",
  "seats_total": 3,
  "seats_available": 3,
  "eta_departure": "2025-09-24T14:00:00Z",
  "cost_per_passenger": 8.50
}
✅ Casos a practicar:
Crear viaje y mostrar confirmación en UI.
Validar que seats_total > 0 y eta_departure > ahora.
2️⃣ trips_search.json → GET /trips?lat=&lng=&radius=10
[
  {
    "tripId": "trip101",
    "driver": { "id": "user45", "name": "Ana", "vehicle": "Toyota Prius" },
    "origin": { "lat": 37.7749, "lng": -122.4194 },
    "destination": { "lat": 37.8040, "lng": -122.2711 },
    "status": "waiting_for_passengers",
    "seats_total": 3,
    "seats_available": 2,
    "eta_departure": "2025-09-24T14:00:00Z",
    "cost_per_passenger": 8.50
  },
  {
    "tripId": "trip102",
    "driver": { "id": "user46", "name": "Luis", "vehicle": "Honda Civic" },
    "origin": { "lat": 37.7800, "lng": -122.4200 },
    "destination": { "lat": 37.8050, "lng": -122.2700 },
    "status": "waiting_for_passengers",
    "seats_total": 4,
    "seats_available": 4,
    "eta_departure": "2025-09-24T15:30:00Z",
    "cost_per_passenger": 7.00
  }
]
✅ Casos a practicar:
Mostrar lista/mapa de viajes disponibles.
Filtrar por distancia, horario o costo.
3️⃣ trips_join.json → POST /trips/{id}/join
{
  "tripId": "trip101",
  "passenger": { "id": "user99", "name": "Sofia" },
  "status": "request_sent"
}
✅ Casos a practicar:
Simular solicitud de pasajero.
Mostrar feedback: “Esperando aceptación del conductor”.
4️⃣ trips_accept.json → POST /trips/{id}/accept
{
  "tripId": "trip101",
  "passenger": { "id": "user99", "name": "Sofia" },
  "status": "accepted",
  "seats_available": 1
}
✅ Casos a practicar:
Actualizar seats_available en UI.
Mostrar pasajero agregado al listado.
5️⃣ trips_details.json → GET /trips/{id}
{
  "tripId": "trip101",
  "driver": { "id": "user45", "name": "Ana", "vehicle": "Toyota Prius" },
  "origin": { "lat": 37.7749, "lng": -122.4194 },
  "destination": { "lat": 37.8040, "lng": -122.2711 },
  "status": "en_route",
  "seats_total": 3,
  "seats_available": 1,
  "passengers": [
    { "id": "user88", "name": "Luis" },
    { "id": "user99", "name": "Sofia" }
  ],
  "route": [
    { "lat": 37.7749, "lng": -122.4194 },
    { "lat": 37.7900, "lng": -122.4000 },
    { "lat": 37.8040, "lng": -122.2711 }
  ],
  "cost_per_passenger": 8.50
}
✅ Casos a practicar:
Mostrar mapa con ruta.
Mostrar lista de pasajeros.
Mostrar estado del viaje y costos.
6️⃣ trips_complete.json → POST /trips/{id}/complete
{
  "tripId": "trip101",
  "status": "completed",
  "seats_taken": 2,
  "total_earnings": 17.00
}
✅ Casos a practicar:
Cambiar UI a “viaje completado”.
Mostrar resumen de ganancias por pasajero.
7️⃣ trips_messages.json → POST /messages
{
  "tripId": "trip101",
  "from": "user99",
  "to": "user45",
  "message": "Hola, voy a llegar 5 min tarde.",
  "timestamp": "2025-09-24T13:55:00Z"
}
✅ Casos a practicar:
Mostrar chat entre conductor y pasajeros.
Formatear hora, orden cronológico.
Simular recepción de nuevos mensajes (polling o async).

🔑 Recomendaciones de práctica
Simula todo el flujo de un viaje:
Crear → Buscar → Unirse → Aceptar → Ver detalles → Completar → Mensajes.
UI dinámica según estado:
waiting_for_passengers, en_route, completed.

Modelos Swift:
struct Trip: Codable { ... }
struct Passenger: Codable { ... }
struct Message: Codable { ... }

Tests y Mocking:
Leer cada .json con Bundle.main.url(forResource:).
Simular async/await y errores para cada endpoint.
