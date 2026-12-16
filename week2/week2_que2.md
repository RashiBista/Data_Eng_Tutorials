# Week 2 Assignment 2: EverJoy Normalization (UNF to 3NF)

## Task

1. Define attributes for the entities.
2. Normalize the sample tables to 3NF and update the ERD.
   - The sample tables are given in UNF.
   - Show each step (UNF → 1NF → 2NF → 3NF).
   - State every partial and transitive dependency.
3. Identify the keys and show them in the diagram.
4. Avoid insert, update and delete anomalies.

## Files

| File | Contents |
|---|---|
| [Week2.xlsx](Week2.xlsx) | Working for each sample table, one sheet per table |

| Sheet | Sample table |
|---|---|
| Sheet1 | Initial Event Sheet |
| Sheet2 | Staff on Event Record |
| Sheet3 | Final Event Record |

**Key notation:** **PK** = primary key, **FK** = foreign key, **CK** = composite key (made of more than one column).

---

## 1. Attributes of the entities

These are the entities in the sample data and their attributes.

| Entity | Attribute | Type | Key | Description |
|---|---|---|---|---|
| Client | Client_ID | VARCHAR(5) | PK | Client code, e.g. `C01` |
| | Client_Name | VARCHAR(100) | | Person or company name |
| Event | Event_ID | INT | PK | Event number, e.g. `101` |
| | Client_ID | VARCHAR(5) | FK → Client | Client who booked the event |
| | Package_Name | VARCHAR(50) | FK → Package | Package chosen for the event |
| Package | Package_Name | VARCHAR(50) | PK | e.g. `Silver Wedding Plan` |
| | Event_Type | VARCHAR(30) | | Wedding, Corporate or Birthday |
| Service | Service_ID | VARCHAR(5) | PK | Service code, e.g. `S01` |
| | Service_Name | VARCHAR(50) | | e.g. `Catering` |
| Staff | Staff_ID | VARCHAR(5) | PK | Staff code, e.g. `E01` |
| | Staff_Name | VARCHAR(100) | | Staff member's name |

Each package belongs to exactly one event type, so Event_Type is stored as an attribute of Package rather than as its own table. The link tables created during normalization (PACKAGE_SERVICE, EVENT_ADDITIONAL_SERVICE and EVENT_STAFF) are listed in section 5.

---

## 2. Initial Event Sheet (Sheet1)

### UNF

`Services in Package` holds several values in one cell, so the table is not in 1NF.

| Event ID | Client ID | Client Name | Event Type | Event Package | Services in Package |
|---|---|---|---|---|---|
| 101 | C01 | Alice Gardner | Wedding | Silver Wedding Plan | Catering, Decoration, Lighting |
| 102 | C02 | Bright Tech Ltd | Corporate | Business Pro Pack | AV Equipment, Catering, Stage Setup |
| 103 | C01 | Alice Gardner | Birthday | Kids Birthday Basic | Decoration, Balloon Setup, Entertainment |

### 1NF

Each service gets its own row, so every cell holds one value. **CK: (Event ID, Service)**

| Event ID | Client ID | Client Name | Event Type | Event Package | Service |
|---|---|---|---|---|---|
| 101 | C01 | Alice Gardner | Wedding | Silver Wedding Plan | Catering |
| 101 | C01 | Alice Gardner | Wedding | Silver Wedding Plan | Decoration |
| 101 | C01 | Alice Gardner | Wedding | Silver Wedding Plan | Lighting |
| 102 | C02 | Bright Tech Ltd | Corporate | Business Pro Pack | AV Equipment |
| 102 | C02 | Bright Tech Ltd | Corporate | Business Pro Pack | Catering |
| 102 | C02 | Bright Tech Ltd | Corporate | Business Pro Pack | Stage Setup |
| 103 | C01 | Alice Gardner | Birthday | Kids Birthday Basic | Decoration |
| 103 | C01 | Alice Gardner | Birthday | Kids Birthday Basic | Balloon Setup |
| 103 | C01 | Alice Gardner | Birthday | Kids Birthday Basic | Entertainment |

**Partial dependency** (a column depends on only part of the composite key):

- Event ID → Client ID, Client Name, Event Type, Event Package

### 2NF

The columns that depend only on Event ID move to their own table.

**EVENT** (PK: Event ID)

| Event ID | Client ID | Client Name | Event Type | Event Package |
|---|---|---|---|---|
| 101 | C01 | Alice Gardner | Wedding | Silver Wedding Plan |
| 102 | C02 | Bright Tech Ltd | Corporate | Business Pro Pack |
| 103 | C01 | Alice Gardner | Birthday | Kids Birthday Basic |

**EVENT_SERVICE** (CK: Event ID + Service)

| Event ID | Service |
|---|---|
| 101 | Catering |
| 101 | Decoration |
| 101 | Lighting |
| 102 | AV Equipment |
| 102 | Catering |
| 102 | Stage Setup |
| 103 | Decoration |
| 103 | Balloon Setup |
| 103 | Entertainment |

**Transitive dependencies** (a non-key column depends on another non-key column):

- Event ID → Client ID → Client Name
- Event ID → Event Package → Event Type
- Event ID → Event Package → Services in the package (the services come with the package, not with the event)

### 3NF

**CLIENT** (PK: Client ID)

| Client ID | Client Name |
|---|---|
| C01 | Alice Gardner |
| C02 | Bright Tech Ltd |

**PACKAGE** (PK: Event Package)

| Event Package | Event Type |
|---|---|
| Silver Wedding Plan | Wedding |
| Business Pro Pack | Corporate |
| Kids Birthday Basic | Birthday |

**EVENT** (PK: Event ID; FK: Client ID, Event Package)

| Event ID | Client ID | Event Package |
|---|---|---|
| 101 | C01 | Silver Wedding Plan |
| 102 | C02 | Business Pro Pack |
| 103 | C01 | Kids Birthday Basic |

**PACKAGE_SERVICE** (CK: Event Package + Service)

| Event Package | Service |
|---|---|
| Silver Wedding Plan | Catering |
| Silver Wedding Plan | Decoration |
| Silver Wedding Plan | Lighting |
| Business Pro Pack | AV Equipment |
| Business Pro Pack | Catering |
| Business Pro Pack | Stage Setup |
| Kids Birthday Basic | Decoration |
| Kids Birthday Basic | Balloon Setup |
| Kids Birthday Basic | Entertainment |

---

## 3. Staff on Event Record (Sheet2)

### UNF / 1NF

Every cell already holds one value, so the table is already in 1NF. **CK: (Event ID, Staff ID)**

| Event ID | Staff ID | Staff Name |
|---|---|---|
| 101 | E01 | Sarah Ling |
| 101 | E03 | Mike Halpert |
| 102 | E02 | Carla Moss |
| 103 | E01 | Sarah Ling |
| 103 | E04 | Jim Rogers |

**Partial dependency:**

- Staff ID → Staff Name

### 2NF

**EVENT_STAFF** (CK: Event ID + Staff ID; FK: Event ID, Staff ID)

| Event ID | Staff ID |
|---|---|
| 101 | E01 |
| 101 | E03 |
| 102 | E02 |
| 103 | E01 |
| 103 | E04 |

**STAFF** (PK: Staff ID). Each staff member appears once.

| Staff ID | Staff Name |
|---|---|
| E01 | Sarah Ling |
| E02 | Carla Moss |
| E03 | Mike Halpert |
| E04 | Jim Rogers |

### 3NF

**Transitive dependencies:** none. Staff Name depends only on Staff ID, and EVENT_STAFF has no non-key columns. The 2NF tables are already in 3NF.

---

## 4. Final Event Record (Sheet3)

### UNF

Two columns hold lists of values.

| Event ID | Event Package | Services in Package | Additional Services Used |
|---|---|---|---|
| 101 | Silver Wedding Plan | Catering, Decoration, Lighting | Fireworks, Live Music |
| 102 | Business Pro Pack | AV Equipment, Catering, Stage Setup | Extra Screens, Event Brochures |
| 103 | Kids Birthday Basic | Decoration, Balloon Setup, Entertainment | Photo Booth, Extra Games Station |

### 1NF

The two list columns are combined into one `Service` column, and `Service Type` records which list each service came from. **CK: (Event ID, Service)**

| Event ID | Event Package | Service | Service Type |
|---|---|---|---|
| 101 | Silver Wedding Plan | Catering | Standard |
| 101 | Silver Wedding Plan | Decoration | Standard |
| 101 | Silver Wedding Plan | Lighting | Standard |
| 101 | Silver Wedding Plan | Fireworks | Additional |
| 101 | Silver Wedding Plan | Live Music | Additional |
| 102 | Business Pro Pack | AV Equipment | Standard |
| 102 | Business Pro Pack | Catering | Standard |
| 102 | Business Pro Pack | Stage Setup | Standard |
| 102 | Business Pro Pack | Extra Screens | Additional |
| 102 | Business Pro Pack | Event Brochures | Additional |
| 103 | Kids Birthday Basic | Decoration | Standard |
| 103 | Kids Birthday Basic | Balloon Setup | Standard |
| 103 | Kids Birthday Basic | Entertainment | Standard |
| 103 | Kids Birthday Basic | Photo Booth | Additional |
| 103 | Kids Birthday Basic | Extra Games Station | Additional |

**Partial dependency:**

- Event ID → Event Package

### 2NF

**EVENT** (PK: Event ID)

| Event ID | Event Package |
|---|---|
| 101 | Silver Wedding Plan |
| 102 | Business Pro Pack |
| 103 | Kids Birthday Basic |

**EVENT_SERVICE** (CK: Event ID + Service)

| Event ID | Service | Service Type |
|---|---|---|
| 101 | Catering | Standard |
| 101 | Decoration | Standard |
| 101 | Lighting | Standard |
| 101 | Fireworks | Additional |
| 101 | Live Music | Additional |
| 102 | AV Equipment | Standard |
| 102 | Catering | Standard |
| 102 | Stage Setup | Standard |
| 102 | Extra Screens | Additional |
| 102 | Event Brochures | Additional |
| 103 | Decoration | Standard |
| 103 | Balloon Setup | Standard |
| 103 | Entertainment | Standard |
| 103 | Photo Booth | Additional |
| 103 | Extra Games Station | Additional |

**Transitive dependency:**

- (Event ID, Service) → Event Package → Service Type. A service is "Standard" when it is part of the event's package, so Service Type is decided by the package, not by the event.

### 3NF

Standard services are stored once per package, and extra services once per event. The `Service Type` column is no longer needed: the table a row is in shows its type.

**EVENT** (PK: Event ID; FK: Event Package)

| Event ID | Event Package |
|---|---|
| 101 | Silver Wedding Plan |
| 102 | Business Pro Pack |
| 103 | Kids Birthday Basic |

**PACKAGE_SERVICE** (CK: Event Package + Service). Standard services.

| Event Package | Service |
|---|---|
| Silver Wedding Plan | Catering |
| Silver Wedding Plan | Decoration |
| Silver Wedding Plan | Lighting |
| Business Pro Pack | AV Equipment |
| Business Pro Pack | Catering |
| Business Pro Pack | Stage Setup |
| Kids Birthday Basic | Decoration |
| Kids Birthday Basic | Balloon Setup |
| Kids Birthday Basic | Entertainment |

**EVENT_ADDITIONAL_SERVICE** (CK: Event ID + Service). Extra services.

| Event ID | Service |
|---|---|
| 101 | Fireworks |
| 101 | Live Music |
| 102 | Extra Screens |
| 102 | Event Brochures |
| 103 | Photo Booth |
| 103 | Extra Games Station |

### 3NF with Service IDs

Service names are replaced with short IDs, so each name is stored only once and can be changed in one place.

**SERVICE** (PK: Service ID)

| Service ID | Service Name |
|---|---|
| S01 | Catering |
| S02 | Decoration |
| S03 | Lighting |
| S04 | Fireworks |
| S05 | Live Music |
| S06 | AV Equipment |
| S07 | Stage Setup |
| S08 | Extra Screens |
| S09 | Event Brochures |
| S10 | Balloon Setup |
| S11 | Entertainment |
| S12 | Photo Booth |
| S13 | Extra Games Station |

**PACKAGE_SERVICE** (CK: Event Package + Service ID; FK: Event Package, Service ID)

| Event Package | Service ID |
|---|---|
| Silver Wedding Plan | S01 |
| Silver Wedding Plan | S02 |
| Silver Wedding Plan | S03 |
| Business Pro Pack | S06 |
| Business Pro Pack | S01 |
| Business Pro Pack | S07 |
| Kids Birthday Basic | S02 |
| Kids Birthday Basic | S10 |
| Kids Birthday Basic | S11 |

**EVENT_ADDITIONAL_SERVICE** (CK: Event ID + Service ID; FK: Event ID, Service ID)

| Event ID | Service ID |
|---|---|
| 101 | S04 |
| 101 | S05 |
| 102 | S08 |
| 102 | S09 |
| 103 | S12 |
| 103 | S13 |

---

## 5. Final 3NF table

The three sample tables combine into this set of 3NF tables.

| Table | Columns | Keys |
|---|---|---|
| CLIENT | Client_ID, Client_Name | PK: Client_ID |
| PACKAGE | Package_Name, Event_Type | PK: Package_Name |
| EVENT | Event_ID, Client_ID, Package_Name | PK: Event_ID; FK: Client_ID → CLIENT, Package_Name → PACKAGE |
| SERVICE | Service_ID, Service_Name | PK: Service_ID |
| PACKAGE_SERVICE | Package_Name, Service_ID | CK: (Package_Name, Service_ID); FK: Package_Name → PACKAGE, Service_ID → SERVICE |
| EVENT_ADDITIONAL_SERVICE | Event_ID, Service_ID | CK: (Event_ID, Service_ID); FK: Event_ID → EVENT, Service_ID → SERVICE |
| STAFF | Staff_ID, Staff_Name | PK: Staff_ID |
| EVENT_STAFF | Event_ID, Staff_ID | CK: (Event_ID, Staff_ID); FK: Event_ID → EVENT, Staff_ID → STAFF |


## 6. Anomalies avoided

| Anomaly | Problem in the UNF/1NF tables | How 3NF fixes it |
|---|---|---|
| Update | Alice Gardner's name appears on every row of events 101 and 103. Changing it in one row but not the others leaves the data inconsistent. | The name is stored once in CLIENT. |
| Update | A package's services are repeated for every event that uses the package. | Each package's services are stored once in PACKAGE_SERVICE. |
| Update | Sarah Ling's name is repeated for every event she works on. | The name is stored once in STAFF. |
| Insert | A new package, service or staff member can't be added until an event uses them. | PACKAGE, SERVICE and STAFF are separate tables and can be filled on their own. |
| Delete | Deleting event 102 would also delete the only record of client Bright Tech Ltd and the Business Pro Pack services. | Clients, packages and services stay in their own tables when an event is deleted. |
