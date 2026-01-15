/**

POST /orders
→ Crear un pedido (origen, destino, tipo de paquete).

GET /orders/{id}
→ Ver estado del pedido (creado, recogiendo, en camino, entregado).

GET /couriers?lat={lat}&lng={lng}
→ Repartidores disponibles cerca.

POST /orders/{id}/cancel
→ Cancelar un pedido.

GET /orders/{id}/tracking
→ Ruta + ubicación en tiempo real del repartidor.

GET /orders/history?userId={id}
→ Historial de pedidos de un usuario.
**/

📁 Estructura recomendada en Xcode
Mocks/
 ├── orders_create.json
 ├── orders_status.json
 ├── couriers_nearby.json
 ├── orders_cancel.json
 ├── orders_tracking.json
 ├── orders_history.json

1️⃣ orders_create.json → POST /orders
{
  "orderId": "order001",
  "status": "created",
  "pickup": { "lat": 37.7749, "lng": -122.4194 },
  "dropoff": { "lat": 37.7840, "lng": -122.4090 },
  "packageType": "small_box",
  "paymentStatus": "pending"
}
✅ Casos a practicar:
Mostrar confirmación de pedido.
Validar campos requeridos (pickup, dropoff, packageType).
2️⃣ orders_status.json → GET /orders/{id}
{
  "orderId": "order001",
  "status": "on_the_way",
  "pickup": { "lat": 37.7749, "lng": -122.4194 },
  "dropoff": { "lat": 37.7840, "lng": -122.4090 },
  "courier": {
    "id": "cour123",
    "name": "Carlos",
    "vehicle": "bike",
    "lat": 37.7760,
    "lng": -122.4180
  },
  "eta_minutes": 12
}
✅ Casos a practicar:
Mostrar courier en MapKit.
Actualizar UI según status (created, picking_up, on_the_way, delivered).
3️⃣ couriers_nearby.json → GET /couriers?lat=&lng=
[
  {
    "id": "cour123",
    "name": "Carlos",
    "vehicle": "bike",
    "lat": 37.7760,
    "lng": -122.4180,
    "available": true
  },
  {
    "id": "cour456",
    "name": "Maria",
    "vehicle": "car",
    "lat": 37.7750,
    "lng": -122.4170,
    "available": true
  }
]
✅ Casos a practicar:
Filtrar por vehículo.
Mostrar lista/mapa de repartidores disponibles.
4️⃣ orders_cancel.json → POST /orders/{id}/cancel
{
  "orderId": "order001",
  "status": "cancelled",
  "cancelReason": "user_request",
  "refundProcessed": true
}
✅ Casos a practicar:
Mostrar mensaje de cancelación.
Validar que no se pueda cancelar un pedido ya entregado.
5️⃣ orders_tracking.json → GET /orders/{id}/tracking
{
  "orderId": "order001",
  "courier": {
    "id": "cour123",
    "name": "Carlos",
    "vehicle": "bike",
    "lat": 37.7765,
    "lng": -122.4185
  },
  "route": [
    { "lat": 37.7749, "lng": -122.4194 },
    { "lat": 37.7765, "lng": -122.4185 },
    { "lat": 37.7840, "lng": -122.4090 }
  ],
  "eta_minutes": 10
}
✅ Casos a practicar:
Mostrar ruta en MapKit.
Actualizar posición del courier en tiempo real (simulación con polling).
6️⃣ orders_history.json → GET /orders/history?userId={id}
{
  "userId": "user123",
  "history": [
    {
      "orderId": "order001",
      "status": "delivered",
      "pickup": { "lat": 37.7749, "lng": -122.4194 },
      "dropoff": { "lat": 37.7840, "lng": -122.4090 },
      "completedAt": "2025-09-24T10:45:00Z",
      "courier": { "name": "Carlos", "vehicle": "bike" }
    },
    {
      "orderId": "order002",
      "status": "delivered",
      "pickup": { "lat": 37.7700, "lng": -122.4200 },
      "dropoff": { "lat": 37.7800, "lng": -122.4100 },
      "completedAt": "2025-09-23T15:20:00Z",
      "courier": { "name": "Maria", "vehicle": "car" }
    }
  ]
}
✅ Casos a practicar:
Mostrar lista de pedidos entregados.
Formatear fechas (completedAt).
Filtrar por estado, fechas, o tipo de paquete.
