# Hevo Data Assignment – PostgreSQL to Snowflake Pipeline

## Overview
This project demonstrates an end-to-end data pipeline using Hevo Data with
PostgreSQL as the source and Snowflake as the destination. The pipeline uses
Logical Replication and applies transformations using Hevo Models.

---

## Architecture
PostgreSQL (Local via Docker)
→ Hevo Data (CDC – Logical Replication)
→ Snowflake
→ Hevo Models for Transformations

---

## Detailed Steps to Reproduce

### 1. Snowflake Setup
- Created a Snowflake free trial account
- Created a database, schema, and warehouse
- Snowflake used as the destination in Hevo

### 2. Hevo Setup
- Signed up to Hevo via Snowflake Partner Connect
- Created a pipeline with:
  - Source: PostgreSQL
  - Destination: Snowflake
  - Ingestion Mode: Logical Replication (CDC)

### 3. PostgreSQL Setup
- PostgreSQL running locally using Docker
- Tables created: customers, orders, feedback
- Data loaded from CSV files
- Logical replication enabled on PostgreSQL

### 4. Connecting Postgres to Hevo
- Local PostgreSQL exposed using an ngrok TCP tunnel
- ngrok forwarded a public TCP endpoint to localhost:5432
- Hevo connected using:
  - ngrok host
  - ngrok port
  - database credentials

### 5. Hevo Transformations (Models)

#### Customers → Username Extraction
- Created a separate Hevo Model
- Derived a `username` field from the email address
- Output table: CUSTOMERS_USERNAME_EXTRACTION

#### Orders → Event Table
- Created an event-based model from order status
- Each order produces one event row
- Output table: ORDER_EVENTS

---

## Assumptions Made
- Order status stored as VARCHAR (not ENUM)
- Each order generates a single event
- Email addresses are valid and contain '@'
- Feedback table has a one-to-one relationship with orders

---

## Transformation Design Choices
- Used separate Hevo Models per transformation for modularity
- Raw tables are not mutated; transformed tables are created separately
- Used Snowflake SQL functions for transformations

---

## Issues & Workarounds
- Local PostgreSQL not publicly accessible
- Resolved by exposing PostgreSQL using ngrok TCP tunneling
- Logical replication required proper role permissions and WAL settings

---

## Validation
Validation queries are provided in the snowflake folder to:
- Verify row counts
- Validate username extraction
- Confirm order events creation

---

## Screenshots

### Hevo Pipeline
![Hevo Pipeline Running](hevo-order-event-model.png)

### Hevo Transformations
![Customer Username Model](hevo-customer-model.png)
![Order Events Model](hevo-order-event-model.png)

### Snowflake Verification
![Customers Username Result](snowflake-customer-result.png)
![Order Events Result](snowflake-event-result.png)


## Deliverables
- Public GitHub repository
- Hevo Pipeline ID
- Hevo Account Team Name
- Loom video walkthrough

