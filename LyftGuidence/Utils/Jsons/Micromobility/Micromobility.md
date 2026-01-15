# 🚲 MicroMobility Endpoints Guide

📁 Carpeta recomendada en tu proyecto:
`Mocks/MicroMobility/`

---

## 1. GET `/micromobility?lat={lat}&lng={lng}`
**Descripción:** Listar vehículos disponibles cerca del usuario.

📄 Archivo mock: **micromobility_list.json**

```json
[
  {
    "id": "scoot101",
    "type": "scooter",
    "lat": 37.7749,
    "lng": -122.4194,
    "battery": 85,
    "status": "available"
  },
  {
    "id": "bike202",
    "type": "bike",
    "lat": 37.7752,
    "lng": -122.4189,
    "battery": 65,
    "status": "available"
  }
]
✅ Casos a practicar:
Mostrar los vehículos en un MapKit.
Filtrar por type (solo scooters o solo bikes).
Mostrar ícono distinto según batería (low, medium, high).
2. POST /unlock
Descripción: Desbloquear un vehículo (el usuario escanea QR o selecciona uno en el mapa).
📄 Archivo mock: unlock_response.json

{
  "id": "scoot101",
  "status": "unlocked",
  "unlock_time": "2025-09-25T09:15:00Z",
  "battery": 85,
  "ride_session": {
    "sessionId": "ride555",
    "startLocation": { "lat": 37.7749, "lng": -122.4194 }
  }
}
✅ Casos a practicar:
Mostrar feedback en la UI (Unlocked, animación de success).
Guardar sessionId en el ViewModel para usarlo después en historial.
Manejar error de desbloqueo (status: failed, vehículo ocupado).
3. GET /micromobility/{id}/history
Descripción: Historial de viajes de un vehículo específico o de un usuario con ese vehículo.
📄 Archivo mock: micromobility_history.json

{
  "id": "scoot101",
  "history": [
    {
      "rideId": "ride001",
      "startTime": "2025-09-20T08:30:00Z",
      "endTime": "2025-09-20T09:00:00Z",
      "distance_km": 3.2,
      "cost_usd": 4.50
    },
    {
      "rideId": "ride002",
      "startTime": "2025-09-22T14:15:00Z",
      "endTime": "2025-09-22T14:45:00Z",
      "distance_km": 5.1,
      "cost_usd": 6.20
    }
  ]
}
✅ Casos a practicar:
Mostrar lista de viajes con formato de fecha legible.
Calcular tiempo total de viaje (end - start).
Sumar costos para mostrar un total gastado.

🎯 Qué practicar con MicroMobility
🔄 Flujo completo
Buscar vehículos →
Seleccionar uno →
Desbloquear →
Ver historial.

🖼️ Estados de UI
available
unlocked
in_use
low_battery
Error de desbloqueo (failed).

🗂️ Modelado de datos
Vehicle (para listado inicial).
UnlockResponse (para POST unlock).
RideHistory (para historial).

🧪 Simulación realista
Mocks separados en .json para cada endpoint.
Cargar en Swift con Bundle.main.url(forResource:).
Usar Task.sleep para simular delay de red.

---
