# Week 2 Assignment 1: EverJoy Event Planners ER Model

## Scenario

EverJoy Event Planners is an event management company in Manchester, UK. It organises corporate events, weddings and private parties, and needs a relational database to track its operations.

- Each **event** is booked by one **client**, and a client may book many events over time.
- Each event has an **event type** (for example wedding, corporate or birthday), and each event type is linked to an **event package**.
- Each package includes a standard list of **services** (for example catering, decoration or lighting). An event can also use services beyond its package, and EverJoy records the services used at each event.
- **Staff** are assigned to events, and EverJoy records who worked on each event.

## Task

Design a conceptual entity relationship model in Crow's Foot notation, showing entities, relationships, cardinality and modality. Attributes are not required, and M:N relationships are allowed because this is a conceptual model and has not been normalised.

## ER Diagram

![EverJoy ER diagram](ER.drawio.png)

## Entities

| Entity | Description |
|---|---|
| Client | A person or organisation that books events |
| Event | A single event organised by EverJoy |
| Event_Type | The category of an event, such as wedding, corporate or birthday |
| Package | The standard event package attached to an event type |
| Services | A service EverJoy provides, such as catering, decoration or lighting |
| Staffs | An EverJoy staff member who can be assigned to events |

## Relationships

| Relationship | Reading | Cardinality |
|---|---|---|
| Client **books** Event | Each client books one or many events. Each event is booked by exactly one client. | 1:M |
| Event_Type **classifies** Event | Each event type classifies zero or many events. Each event belongs to exactly one event type. | 1:M |
| Event_Type **linked to** Package | Each event type is linked to exactly one package, and each package is linked to exactly one event type. | 1:1 |
| Package **includes (standard)** Services | Each package includes one or many services. Each service is included in zero or many packages. | M:N |
| Event **uses (additional)** Services | Each event uses zero or many additional services. Each service is used in zero or many events. | M:N |
| Staffs **works on** Event | Each staff member works on zero or many events. Each event has one or many staff working on it. | M:N |

## Notation used

The diagram uses Crow's Foot notation. The symbol next to an entity shows how many of that entity can relate to one instance of the other entity.

| Symbol | Meaning |
|---|---|
| `\|\|` | Exactly one (mandatory) |
| `\|<` | One or many (mandatory) |
| `o<` | Zero or many (optional) |

## Notes

- Standard services come from the path Event → Event_Type → Package → Services. Extra services used at a particular event are recorded through the direct Event – Services relationship.
- The three M:N relationships (Package–Services, Event–Services and Staffs–Event) are left unresolved because this is a conceptual model. In a logical model, each one would become an associative entity.
