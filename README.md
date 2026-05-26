# Fabric Connect

Prototipo de integración CDC en tiempo real desde PostgreSQL hacia Microsoft Fabric usando Debezium Server y Azure Event Hubs.

## Arquitectura inicial

PostgreSQL -> Debezium Server -> Azure Event Hubs -> Python Worker -> Microsoft Fabric OneLake

## Componentes actuales

- PostgreSQL 16 en Docker
- Debezium Server en Docker
- Configuración CDC mediante logical replication
- Publicación de eventos hacia Azure Event Hubs usando endpoint Kafka-compatible

## Estado actual

- PostgreSQL preparado con `wal_level=logical`
- Tabla de prueba `clientes`
- Debezium configurado para leer cambios CDC
- Pendiente sustituir placeholders de Azure Event Hubs por valores reales

## Arranque local

```bash
docker compose up -d
