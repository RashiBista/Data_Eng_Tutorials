# Week 2 Assignment 1: EverJoy Event Planners ER Model

## Scenario

EverJoy Event Planners is an event management company in Manchester, UK. It organises corporate events, weddings and private parties, and needs a relational database to track its operations.

- Each **event** is booked by one **client**, and a client may book many events over time.
- Each event has an **event type** (for example wedding, corporate or birthday), and each event type is linked to an **event package**.
- Each package includes a standard list of **services** (for example catering, decoration or lighting). An event can also use services beyond its package, and EverJoy records the services used at each event.
- **Staff** are assigned to events, and EverJoy records who worked on each event.

## Task

Design a conceptual entity relationship model in Crow's Foot notation, showing entities, relationships, cardinality and modality. Attributes are not required, and M:N relationships are allowed because this is a conceptual model and has not been normalised.

## Business Rules

These rules come from the case study, and each one corresponds to a relationship in the diagram.

1. A client books one or many events. Each event is booked by exactly one client.
2. Each event belongs to exactly one event type. An event type can classify zero or many events, so a type can exist before any event of that type is booked.
3. Each event type is linked to exactly one package, and each package belongs to exactly one event type.
4. Each package includes one or many standard services. A service can be part of zero or many packages, so a service can be offered only as an extra.
5. An event can use zero or many additional services beyond those in its package. A service can be used as an extra at zero or many events.
6. Each event has one or many staff members working on it. A staff member can work on zero or many events, so new staff can be recorded before their first event.
7. An event's standard services are not stored against the event directly. They follow from its event type's package (Event → Event_Type → Package → Service), and only the extra services are recorded per event.

## ER Diagram

![EverJoy ER diagram](ER.drawio.png)

## Entities

| Entity | Description |
|---|---|
| Client | A person or organisation that books events |
| Event | A single event organised by EverJoy |
| Event_Type | The category of an event, such as wedding, corporate or birthday |
| Package | The standard event package attached to an event type |
| Service | A service EverJoy provides, such as catering, decoration or lighting |
| Staff | An EverJoy staff member who can be assigned to events |

## Relationships

| Relationship | Reading | Cardinality |
|---|---|---|
| Client **books** Event | Each client books one or many events. Each event is booked by exactly one client. | 1:M |
| Event_Type **classifies** Event | Each event type classifies zero or many events. Each event belongs to exactly one event type. | 1:M |
| Event_Type **linked to** Package | Each event type is linked to exactly one package, and each package is linked to exactly one event type. | 1:1 |
| Package **includes (standard)** Service | Each package includes one or many services. Each service is included in zero or many packages. | M:N |
| Event **uses (additional)** Service | Each event uses zero or many additional services. Each service is used in zero or many events. | M:N |
| Staff **works on** Event | Each staff member works on zero or many events. Each event has one or many staff working on it. | M:N |

## Notation used

The diagram uses Crow's Foot notation. The symbol next to an entity shows how many of that entity can relate to one instance of the other entity.

| Symbol | Meaning |
|---|---|
| `\|\|` | Exactly one (mandatory) |
| `\|<` | One or many (mandatory) |
| `o<` | Zero or many (optional) |

## Notes

- Standard services come from the path Event → Event_Type → Package → Service. Extra services used at a particular event are recorded through the direct Event – Service relationship.
- The three M:N relationships (Package–Service, Event–Service and Staff–Event) are left unresolved because this is a conceptual model. In a logical model, each one would become an associative entity.
