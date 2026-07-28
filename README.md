# Robotics Labs Spec

---

## How to run that
### Run docker
```bash
docker compose up --build
```
---

### Run server
```bash
npm start
```
---
### Run test
```bash
npm test
```
---

### Endpoins
| method + path | status | statucCode |
| --- | --- | --- | 
| POST /users | pending | 201/400/500 |
| GET /users/:userId | pending | 200/400/404/500 |
| POST /sessions/:sessionId/register | pending | 201/400/409/500| 
| GET /sessions/:sessionId | pending | 200/400/404/500 |

---

```text
robotics-lab-spec/
├── db-connection/
│   ├── mongo.db.js           # Users by Atlas
│   └── mysql.db.js           # Sessions by supabase
│
├── repositories/
│   ├── users.repository.js
│   └── sessions.repository.js
│
├── services/
│   ├── users.service.js
│   └── sessions.service.js
│
├── routes/
│   ├── users.route.js
│   └── sessions.route.js
│
├── tests/                         # Test on connection & services
|   └── services/
│       ├── users.service.test.js
|       └── sessions.service.test.js
│
├── schema/                        # create schema by (zod)
│   ├── user.js
│   └── session.js
│
├── utils/                         # Helpers function
│   └── validator.js
|
├── server.js
├── config.js
|
├── .dockerignore
├── DockerFile
├── docker-compose.yaml
|
├── .gitignore                  
├── example.env                  
├── .env                  
├── README.md
└── package.json
```
---

## Choce database for users & sessions
### MongoDB - users
Beacause users there is a field of array (labsessionsIds) and there is no refrence that can't change data.

---

### MySQL & Supabase - sessions
Beacause in users there is a field that have a primary key of sessions.
### Schema sessions:
| field | type |
| --- | --- |
|  id | string primary key automatic goes up |
| topic | string not null |
| dateTime | string not null |
| capacity | integger not null and positive number |

---

