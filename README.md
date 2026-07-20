# liquibase_multi_environment
liquibase_multi_environment
$ cat docker-compose-liquibase-new.yaml
services:

  postgres:
    image: postgres:15
    container_name: ${ENVIRONMENT}-postgres

    environment:
      POSTGRES_DB: ${DB_NAME}
      POSTGRES_USER: ${DB_USER}
      POSTGRES_PASSWORD: ${DB_PASSWORD}

    volumes:
      - postgres-data:/var/lib/postgresql/data

    networks:
      default:
        aliases:
          - postgres

    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER} -d ${DB_NAME}"]
      interval: 5s
      timeout: 5s
      retries: 10

  liquibase:
    image: liquibase/liquibase:latest
    container_name: liquibase-${ENVIRONMENT}
    depends_on:
      postgres:
        condition: service_healthy

    environment:
      LIQUIBASE_COMMAND_URL: jdbc:postgresql://${DB_HOST}:${DB_PORT}/${DB_NAME}
      LIQUIBASE_COMMAND_USERNAME: ${DB_USER}
      LIQUIBASE_COMMAND_PASSWORD: ${DB_PASSWORD}
      LIQUIBASE_COMMAND_CHANGELOG_FILE: ${CHANGELOG_FILE}
      LIQUIBASE_SEARCH_PATH: /liquibase/changelog

    volumes:
      - ./changelog:/liquibase/changelog
      - ./drivers:/liquibase/lib

    command: update

    networks:
      - default

volumes:
  postgres-data:
    name: ${ENVIRONMENT}-postgres-data

networks:
  default:
    # name: ${ENVIRONMENT}-liquibase-network

    name: liquibase-network					# common network 



docker compose --env-file .env.dev -p dev -f docker-compose-liquibase-new.yaml exec postgres psql -U ${DB_USER} -d ${DB_NAME} -w

docker compose \
--env-file .env.dev \
-p dev \
-f docker-compose-liquibase-new.yaml \
exec postgres psql -U liquibase -d example_dev -w



docker compose \
--env-file .env.dev \
-p dev \
-f docker-compose-liquibase-new.yaml \
run --rm liquibase status


docker compose \
--env-file .env.dev \
-p dev \
-f docker-compose-liquibase-new.yaml \
run --rm liquibase \
--defaults-file=changelog/config/liquibase-dev.properties status


$ docker compose -f ../../docker-compose-liquibase-new.yaml --env-file ../../.env.dev -p dev run -it --rm liquibase status
time="2026-07-20T13:36:17+05:30" level=warning msg="Found orphan containers ([dev-liquibase-run-3cc553cc80c9 dev-liquibase-run-42207c58f24b]) for this project. If you removed or renamed this service in your compose file, you can run this command with the --remove-orphans flag to clean it up."
[+] Creating 1/1
 ✔ Container dev-postgres  Running                                                                                                                                                                    0.0s
####################################################
##   _     _             _ _                      ##
##  | |   (_)           (_) |                     ##
##  | |    _  __ _ _   _ _| |__   __ _ ___  ___   ##
##  | |   | |/ _` | | | | | '_ \ / _` / __|/ _ \  ##
##  | |___| | (_| | |_| | | |_) | (_| \__ \  __/  ##
##  \_____/_|\__, |\__,_|_|_.__/ \__,_|___/\___|  ##
##              | |                               ##
##              |_|                               ##
##                                                ##
##  Get documentation at docs.liquibase.com       ##
##  Get certified courses at learn.liquibase.com  ##
##                                                ##
####################################################
Starting Liquibase at 08:06:19 using Java 21.0.11 (version 5.0.3 #10665 built at 2026-05-13 17:55+0000)
Liquibase Version: 5.0.3

1 changeset has not been applied to liquibase@jdbc:postgresql://postgres:5432/example_dev
     dev/changesets/001-create-user-table.xml::001::rahil
Liquibase command 'status' was executed successfully.


$ docker compose -f ../../docker-compose-liquibase-new.yaml --env-file ../../.env.dev -p dev run -it --rm liquibase update
time="2026-07-20T13:37:49+05:30" level=warning msg="Found orphan containers ([dev-liquibase-run-3cc553cc80c9 dev-liquibase-run-42207c58f24b]) for this project. If you removed or renamed this service in your compose file, you can run this command with the --remove-orphans flag to clean it up."
[+] Creating 1/1
 ✔ Container dev-postgres  Running                                                                                                                                                                    0.0s
####################################################
##   _     _             _ _                      ##
##  | |   (_)           (_) |                     ##
##  | |    _  __ _ _   _ _| |__   __ _ ___  ___   ##
##  | |   | |/ _` | | | | | '_ \ / _` / __|/ _ \  ##
##  | |___| | (_| | |_| | | |_) | (_| \__ \  __/  ##
##  \_____/_|\__, |\__,_|_|_.__/ \__,_|___/\___|  ##
##              | |                               ##
##              |_|                               ##
##                                                ##
##  Get documentation at docs.liquibase.com       ##
##  Get certified courses at learn.liquibase.com  ##
##                                                ##
####################################################
Starting Liquibase at 08:07:51 using Java 21.0.11 (version 5.0.3 #10665 built at 2026-05-13 17:55+0000)
Liquibase Version: 5.0.3

Running Changeset: dev/changesets/001-create-user-table.xml::001::rahil

UPDATE SUMMARY
Run:                          1
Previously run:               0
Filtered out:                 0
-------------------------------
Total change sets:            1

Liquibase: Update has been successful. Rows affected: 0
Liquibase command 'update' was executed successfully.

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase/changelog/dev
$ docker compose -f ../../docker-compose-liquibase-new.yaml --env-file ../../.env.dev -p dev run -it --rm liquibase history
time="2026-07-20T13:37:58+05:30" level=warning msg="Found orphan containers ([dev-liquibase-run-3cc553cc80c9 dev-liquibase-run-42207c58f24b]) for this project. If you removed or renamed this service in your compose file, you can run this command with the --remove-orphans flag to clean it up."
[+] Creating 1/1
 ✔ Container dev-postgres  Running                                                                                                                                                                    0.0s
####################################################
##   _     _             _ _                      ##
##  | |   (_)           (_) |                     ##
##  | |    _  __ _ _   _ _| |__   __ _ ___  ___   ##
##  | |   | |/ _` | | | | | '_ \ / _` / __|/ _ \  ##
##  | |___| | (_| | |_| | | |_) | (_| \__ \  __/  ##
##  \_____/_|\__, |\__,_|_|_.__/ \__,_|___/\___|  ##
##              | |                               ##
##              |_|                               ##
##                                                ##
##  Get documentation at docs.liquibase.com       ##
##  Get certified courses at learn.liquibase.com  ##
##                                                ##
####################################################
Starting Liquibase at 08:08:00 using Java 21.0.11 (version 5.0.3 #10665 built at 2026-05-13 17:55+0000)
Liquibase Version: 5.0.3

Liquibase History for jdbc:postgresql://postgres:5432/example_dev

+---------------+------------------+------------------------------------------+------------------+--------------+-----+
| Deployment ID | Update Date      | Changelog Path                           | Changeset Author | Changeset ID | Tag |
+---------------+------------------+------------------------------------------+------------------+--------------+-----+
| 4534870707    | 7/20/26, 8:07 AM | dev/changesets/001-create-user-table.xml | rahil            | 001          |     |
+---------------+------------------+------------------------------------------+------------------+--------------+-----+

Liquibase command 'history' was executed successfully.

$ docker inspect dev-postgres --format '{{json .NetworkSettings.Networks}}'
{"dev-liquibase-network":{"IPAMConfig":{"IPv4Address":"","IPv6Address":""},"Links":null,"Aliases":["dev-postgres","postgres","postgres"],"DriverOpts":null,"GwPriority":0,"NetworkID":"65a71129324d3c99ce98ac31b692957a17421e0db70d38747e5ce90e751921b3","EndpointID":"c9dd00739485199f3da3afd90bbb2f2811193ff766399a4c9258e9dd28885bcd","Gateway":"172.21.0.1","IPAddress":"172.21.0.2","MacAddress":"e6:16:27:a2:17:6b","IPPrefixLen":16,"IPv6Gateway":"","GlobalIPv6Address":"","GlobalIPv6PrefixLen":0,"DNSNames":["dev-postgres","postgres","33109449555f"]}}

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ docker inspect qa-postgres --format '{{json .NetworkSettings.Networks}}'

error: no such object: qa-postgres

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ docker network ls
NETWORK ID     NAME                    DRIVER    SCOPE
c561d1706293   bridge                  bridge    local
65a71129324d   dev-liquibase-network   bridge    local
d5b751b56703   host                    host      local
1dd24dae487b   kind                    bridge    local
059925799b78   liquibase_default       bridge    local
da0857f763ff   none                    null      local
e2b58d45b969   redis-network           bridge    local



liquibase diff \
--reference-url=jdbc:postgresql://dev-postgres:5432/example_dev \
--reference-username=liquibase \
--reference-password=liquibase \
--url=jdbc:postgresql://qa-postgres:5432/example_qa \
--username=liquibase \
--password=Liquibase



docker compose \
--env-file .env.dev \
-p dev \
-f docker-compose-liquibase-new.yaml \
run --rm liquibase \
liquibase diff \
--reference-url=jdbc:postgresql://dev-postgres:5432/example_dev \
--reference-username=liquibase \
--reference-password=liquibase \
--url=jdbc:postgresql://qa-postgres:5432/example_qa \
--username=liquibase \
--password=liquibase


Starting Liquibase at 09:38:11 using Java 21.0.11 (version 5.0.3 #10665 built at 2026-05-13 17:55+0000)
Liquibase Version: 5.0.3


Diff Results:
Reference Database: liquibase @ jdbc:postgresql://dev-postgres:5432/example_dev (Default Schema: public)
Comparison Database: liquibase @ jdbc:postgresql://qa-postgres:5432/example_qa (Default Schema: public)
Compared Schemas: public
Product Name: EQUAL
Product Version: EQUAL
Missing Catalog(s): NONE
Unexpected Catalog(s): NONE
Changed Catalog(s):
     example_dev
          name changed from 'example_dev' to 'example_qa'
Missing Column(s):
     public.users.id
     public.users.name
Unexpected Column(s): NONE
Changed Column(s): NONE
Missing Foreign Key(s): NONE
Unexpected Foreign Key(s): NONE
Changed Foreign Key(s): NONE
Missing Index(s):
     users_pkey UNIQUE  ON public.users(id)
Unexpected Index(s): NONE
Changed Index(s): NONE
Missing Primary Key(s):
     users_pkey on public.users(id)
Unexpected Primary Key(s): NONE
Changed Primary Key(s): NONE
Missing Schema(s): NONE
Unexpected Schema(s): NONE
Changed Schema(s): NONE
Missing Sequence(s): NONE
Unexpected Sequence(s): NONE
Changed Sequence(s): NONE
Missing Table(s):
     users
Unexpected Table(s): NONE
Changed Table(s): NONE
Missing Unique Constraint(s): NONE
Unexpected Unique Constraint(s): NONE
Changed Unique Constraint(s): NONE
Missing View(s): NONE
Unexpected View(s): NONE
Changed View(s): NONE
Liquibase command 'diff' was executed successfully.






===================================================================



$ cat docker-compose-liquibase-new.yaml
services:

  postgres:
    image: postgres:15
    container_name: ${ENVIRONMENT}-postgres

    environment:
      POSTGRES_DB: ${DB_NAME}
      POSTGRES_USER: ${DB_USER}
      POSTGRES_PASSWORD: ${DB_PASSWORD}

    volumes:
      - postgres-data:/var/lib/postgresql/data

    networks:
      default:
        aliases:
          - postgres

    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER} -d ${DB_NAME}"]
      interval: 5s
      timeout: 5s
      retries: 10

  liquibase:
    image: liquibase/liquibase:latest
    container_name: liquibase-${ENVIRONMENT}
    depends_on:
      postgres:
        condition: service_healthy

    environment:
      LIQUIBASE_COMMAND_URL: jdbc:postgresql://${DB_HOST}:${DB_PORT}/${DB_NAME}
      LIQUIBASE_COMMAND_USERNAME: ${DB_USER}
      LIQUIBASE_COMMAND_PASSWORD: ${DB_PASSWORD}
      LIQUIBASE_COMMAND_CHANGELOG_FILE: ${CHANGELOG_FILE}
      LIQUIBASE_SEARCH_PATH: /liquibase/changelog

    volumes:
      - ./changelog:/liquibase/changelog
      - ./drivers:/liquibase/lib

    command: update

    networks:
      - default

volumes:
  postgres-data:
    name: ${ENVIRONMENT}-postgres-data

networks:
  default:
    name: ${ENVIRONMENT}-liquibase-network



SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ ls -l changelog/
total 24
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 15:12 backup-20260717-153601/
-rw-r--r-- 1 SAGAR V 197121 538 Jul 20 11:09 changelog-master.xml
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 16:01 common/
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 16:32 config/
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 16:01 dev/
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 16:02 prod/
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 16:01 qa/

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ ls -l changelog/config/
total 4
-rw-r--r-- 1 SAGAR V 197121 262 Jul 17 16:32 liquibase-common.properties
-rw-r--r-- 1 SAGAR V 197121 354 Jul 17 16:26 liquibase-dev.properties
-rw-r--r-- 1 SAGAR V 197121 365 Jul 17 16:25 liquibase-prod.properties
-rw-r--r-- 1 SAGAR V 197121 351 Jul 17 16:27 liquibase-qa.properties

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ ls -l changelog/dev/
total 5
-rw-r--r-- 1 SAGAR V 197121 420 Jul 17 16:01 changelog-dev.xml
drwxr-xr-x 1 SAGAR V 197121   0 Jul 17 14:50 changesets/


docker compose --env-file .env.dev -f docker-compose-liquibase-new.yaml up -d

[+] Running 4/4
 ✔ Network dev-liquibase-network  Created 0.1s
 ✔ Volume dev-postgres-data       Created 0.0s
 ✔ Container dev-postgres         Healthy 6.2s
 ✔ Container liquibase-dev        Started  



$ docker compose -f docker-compose-liquibase-new.yaml --env-file .env.dev -p dev run -it --rm liquibase bash
[+] Creating 1/1
 ✔ Container dev-postgres  Running                                                                                                                                                                    0.0s
liquibase@229cab62ba58:~$ env | grep -i liquibase
LIQUIBASE_SEARCH_PATH=/liquibase/changelog
PWD=/liquibase
LIQUIBASE_COMMAND_URL=jdbc:postgresql://postgres:5432/example_dev
HOME=/liquibase
LIQUIBASE_HOME=/liquibase
LIQUIBASE_COMMAND_CHANGELOG_FILE=dev/changelog-dev.xml
DOCKER_LIQUIBASE=true
LIQUIBASE_COMMAND_PASSWORD=liquibase
LIQUIBASE_COMMAND_USERNAME=liquibase
liquibase@229cab62ba58:~$



$ docker volume ls | grep postgres-data
local     dev-postgres-data
local     liquibase-poc-postgres-data
local     liquibase_postgres-data


$ docker network ls | grep liquibase
b87793c3b37a   dev-liquibase-network   bridge    local
059925799b78   liquibase_default       bridge    local


$ docker compose --env-file .env.dev -p dev -f docker-compose-liquibase-new.yaml ps -a
NAME            IMAGE                        COMMAND                  SERVICE     CREATED         STATUS                     PORTS
dev-postgres    postgres:15                  "docker-entrypoint.s…"   postgres    6 minutes ago   Up 6 minutes (healthy)     5432/tcp
liquibase-dev   liquibase/liquibase:latest   "/liquibase/docker-e…"   liquibase   6 minutes ago   Exited (0) 6 minutes ago


SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ docker compose --env-file .env.qa -p qa -f docker-compose-liquibase-new.yaml ps -a
NAME           IMAGE                        COMMAND                  SERVICE     CREATED              STATUS                          PORTS
liquibase-qa   liquibase/liquibase:latest   "/liquibase/docker-e…"   liquibase   About a minute ago   Exited (0) About a minute ago
qa-postgres    postgres:15                  "docker-entrypoint.s…"   postgres    About a minute ago   Up About a minute (healthy)     5432/tcp

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ docker compose --env-file .env.prod -p prod -f docker-compose-liquibase-new.yaml ps -a
NAME             IMAGE                        COMMAND                  SERVICE     CREATED              STATUS                          PORTS
liquibase-prod   liquibase/liquibase:latest   "/liquibase/docker-e…"   liquibase   About a minute ago   Exited (0) About a minute ago
prod-postgres    postgres:15                  "docker-entrypoint.s…"   postgres    About a minute ago   Up About a minute (healthy)     5432/tcp




$ docker compose -f docker-compose-liquibase-new.yaml --env-file .env.dev -p dev run -it --rm liquibase bash
time="2026-07-20T11:38:08+05:30" level=warning msg="Found orphan containers ([dev-liquibase-run-3cc553cc80c9 dev-liquibase-run-42207c58f24b]) for this project. If you removed or renamed this service in your compose file, you can run this command with the --remove-orphans flag to clean it up."
[+] Creating 1/1
 ✔ Container dev-postgres  Running                                                                                                                                                                    0.0s
liquibase@98edd43aa1a1:~$



liquibase@98edd43aa1a1:~$ liquibase  --defaults-file changelog/config/liquibase-dev.properties status



$ docker ps -a -n 6
CONTAINER ID   IMAGE                        COMMAND                  CREATED          STATUS                          PORTS      NAMES
ccd303675114   liquibase/liquibase:latest   "/liquibase/docker-e…"   2 minutes ago    Exited (0) About a minute ago              liquibase-prod
f8f1fe52eb9b   postgres:15                  "docker-entrypoint.s…"   2 minutes ago    Up 2 minutes (healthy)          5432/tcp   prod-postgres
1aae7e2137a9   liquibase/liquibase:latest   "/liquibase/docker-e…"   2 minutes ago    Exited (0) 2 minutes ago                   liquibase-qa
9582ee169f66   postgres:15                  "docker-entrypoint.s…"   2 minutes ago    Up 2 minutes (healthy)          5432/tcp   qa-postgres
96870873e15e   liquibase/liquibase:latest   "/liquibase/docker-e…"   10 minutes ago   Exited (0) 10 minutes ago                  liquibase-dev
570c9703a356   postgres:15                  "docker-entrypoint.s…"   10 minutes ago   Up 10 minutes (healthy)         5432/tcp   dev-postgres




$ docker compose --env-file .env.dev -p dev -f docker-compose-liquibase-new.yaml exec -it  postgres  bash
root@570c9703a356:/# psql -U liquibase -d example_dev -w







SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ docker network ls | grep liquibase
b87793c3b37a   dev-liquibase-network    bridge    local
059925799b78   liquibase_default        bridge    local
ad63a408ee52   prod-liquibase-network   bridge    local
d7aa26181c23   qa-liquibase-network     bridge    local

SAGAR V@DESKTOP-OILEPON MINGW64 /c/RAHIL_AI_ML/liquibase
$ docker network ls | grep liquibase
b87793c3b37a   dev-liquibase-network    bridge    local
059925799b78   liquibase_default        bridge    local
ad63a408ee52   prod-liquibase-network   bridge    local
d7aa26181c23   qa-liquibase-network     bridge    local






DEV
 ├── dev-postgres
 ├── dev-postgres-data
 └── dev network

QA
 ├── qa-postgres
 ├── qa-postgres-data
 └── qa network

PROD
 ├── prod-postgres
 ├── prod-postgres-data
 └── prod network






=========================================================



liquibase --defaults-file=changelog/config/liquibase-common.properties validate
liquibase validate 

docker compose -f <> run -it --rm liquibase bash 
docker compose -f docker-compose-liquibase-new.yaml exec -it postgres psql -U liquibase -d example -w -c '\dt'

docker compose -f <> exec -it postgres bash
psql -U liquibase -d example -w 

create a schema if not exists 



$ docker compose --env-file .env.dev -f docker-compose-liquibase-new.yaml config | grep container_name
time="2026-07-20T11:11:57+05:30" level=warning msg="project has been loaded without an explicit name from a symlink. Using name \"liquibase\""
    container_name: liquibase-dev
    container_name: dev-postgres

$ docker compose --env-file .env.qa  -f docker-compose-liquibase-new.yaml config | grep container_name
time="2026-07-20T11:11:57+05:30" level=warning msg="project has been loaded without an explicit name from a symlink. Using name \"liquibase\""
    container_name: liquibase-qa
    container_name: qa-postgres

$ docker compose --env-file .env.prod -f docker-compose-liquibase-new.yaml config | grep container_name
time="2026-07-20T11:12:11+05:30" level=warning msg="project has been loaded without an explicit name from a symlink. Using name \"liquibase\""
    container_name: liquibase-prod
    container_name: prod-postgres


docker compose -p dev --env-file .env.dev -f docker-compose-liquibase-new.yaml up -d

docker compose -p qa --env-file .env.qa -f docker-compose-liquibase-new.yaml up -d

docker compose -p prod --env-file .env.prod -f docker-compose-liquibase-new.yaml up -d


docker volume ls | grep postgres-data


docker network ls | grep liquibase


=============================================================



Your structure is already close to a good multi-environment Liquibase setup. A cleaner approach is:

.
├── common/
│   ├── changelog.xml
│   └── changesets/
│
├── dev/
│   ├── changelog-dev.xml
│   └── changesets/
│
├── qa/
│   ├── changelog-qa.xml
│   └── changesets/
│
├── prod/
│   ├── changelog-prod.xml
│   └── changesets/
│
└── config/
    ├── liquibase-common.properties
    ├── liquibase-dev.properties
    ├── liquibase-qa.properties
    └── liquibase-prod.properties
1. Common properties

config/liquibase-common.properties

LIQUIBASE_SEARCH_PATH=/liquibase
LIQUIBASE_COMMAND_CHANGELOG_FILE=common/changelog.xml

2. Dev properties

config/liquibase-dev.properties

LIQUIBASE_SEARCH_PATH=/liquibase

LIQUIBASE_COMMAND_CHANGELOG_FILE=dev/changelog-dev.xml

LIQUIBASE_COMMAND_URL=jdbc:postgresql://dev-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=dev_password

3. QA properties

config/liquibase-qa.properties

LIQUIBASE_SEARCH_PATH=/liquibase

LIQUIBASE_COMMAND_CHANGELOG_FILE=qa/changelog-qa.xml

LIQUIBASE_COMMAND_URL=jdbc:postgresql://qa-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=qa_password

4. Prod properties

config/liquibase-prod.properties

LIQUIBASE_SEARCH_PATH=/liquibase

LIQUIBASE_COMMAND_CHANGELOG_FILE=prod/changelog-prod.xml

LIQUIBASE_COMMAND_URL=jdbc:postgresql://prod-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=prod_password
5. Include common changelog in environment changelogs

Example:

dev/changelog-dev.xml

<?xml version="1.0" encoding="UTF-8"?>
<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
       http://www.liquibase.org/xml/ns/dbchangelog
       http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.20.xsd">

    <include file="common/changelog.xml"/>

    <includeAll path="dev/changesets"/>

</databaseChangeLog>

qa/changelog-qa.xml

<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
       http://www.liquibase.org/xml/ns/dbchangelog
       http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.20.xsd">

    <include file="common/changelog.xml"/>

    <includeAll path="qa/changesets"/>

</databaseChangeLog>

prod/changelog-prod.xml

<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
       http://www.liquibase.org/xml/ns/dbchangelog
       http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.20.xsd">

    <include file="common/changelog.xml"/>

    <includeAll path="prod/changesets"/>

</databaseChangeLog>

6. Run per environment

Development:

liquibase \
  --defaults-file=config/liquibase-dev.properties \
  update

QA:

liquibase \
  --defaults-file=config/liquibase-qa.properties \
  update

Production:

liquibase \
  --defaults-file=config/liquibase-prod.properties \
  update
Optional improvement: avoid repeating common properties

You can use Liquibase property inheritance:

liquibase-dev.properties

liquibase.defaultsFile=config/liquibase-common.properties

LIQUIBASE_COMMAND_CHANGELOG_FILE=dev/changelog-dev.xml
LIQUIBASE_COMMAND_URL=jdbc:postgresql://dev-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=dev_password

This keeps environment files small and makes changes like changelog location or search path apply everywhere.


=============================================



liquibase/
│
├── changelog-master.xml
│
├── common/
│   ├── changelog.xml
│   └── changesets/
│
├── dev/
│   ├── changelog-dev.xml
│   └── changesets/
│
├── qa/
│   ├── changelog-qa.xml
│   └── changesets/
│
└── prod/
    ├── changelog-prod.xml
    └── changesets/

                           liquibase update
                                  |
                       changelog-master.xml
                                  |
        +-------------------------+-------------------------+-------------------------+
        |                         |                         |                         |
 common/changelog.xml      dev/changelog-dev.xml    qa/changelog-qa.xml   prod/changelog-prod.xml
        |                         |                         |                         |
 common/changesets/        dev/changesets/          qa/changesets/         prod/changesets/


Single entry point: changelog-master.xml
Modular: Each environment owns its own changelog and changesets.
Consistent: Every folder has the same internal layout (changelog + changesets).
Easy to extend: Adding a new module is straightforward. For example:

reporting/
├── changelog-reporting.xml
└── changesets/

<include file="reporting/changelog-reporting.xml"/>



==============================================




  liquibase/
│
├── changelog-master.xml        <-- Entry point
│
├── changelog.xml               <-- Common database changes
├── changelog-dev.xml           <-- Development-only
├── changelog-qa.xml            <-- QA-only
├── changelog-prod.xml          <-- Production-only
│
├── changesets/
├── changesets-dev/
├── changesets-qa/
├── changesets-prod/
│
├── rollback-changelog.xml
└── backup/
  
                         liquibase update
                                  |
                                  v
                       changelog-master.xml
                                  |
        +-------------------------+-------------------------+-------------------------+
        |                         |                         |                         |
        v                         v                         v                         v
   changelog.xml           changelog-dev.xml         changelog-qa.xml        changelog-prod.xml
        |                         |                         |                         |
        v                         v                         v                         v
   changesets/            changesets-dev/          changesets-qa/         changesets-prod/

Benefits of this layout
Single entry point: You always run Liquibase against changelog-master.xml.
Separation of concerns: Shared changes stay in changesets/, while environment-specific changes are isolated.
Scalability: You can add more modules later (for example, changelog-reporting.xml or changelog-billing.xml) without reorganizing the project.
Maintainability: Teams can own different changelog files and directories with minimal overlap.





liquibase/
│
├── changelog-master.xml
│
├── common/
│   ├── changelog.xml
│   └── changesets/
│       ├── 001-create-user-table.xml
│       ├── 002-create-product-table.xml
│       └── 003-add-index.sql
│
├── dev/
│   ├── changelog-dev.xml
│   └── changesets/
│       ├── 001-load-dev-data.xml
│       └── 002-create-test-user.sql
│
├── qa/
│   ├── changelog-qa.xml
│   └── changesets/
│       ├── 001-load-qa-data.xml
│       └── 002-create-qa-user.sql
│
├── prod/
│   ├── changelog-prod.xml
│   └── changesets/
│       ├── 001-create-audit-table.xml
│       └── 002-create-audit-index.sql
│
└── rahil/
    ├── changelog-rahil.xml
    └── changesets/
        ├── 001-create-dept-table.xml
        ├── 002-create-emp-table.yaml
        ├── 003-create-project-table.json
        └── ...


For a production project, I would make one conceptual adjustment:

Use common/ for migrations that every environment receives.
Use dev/, qa/, and prod/ only for environment-specific data or configuration (for example, seed data, test users, or QA-only reference data), not for different versions of the application schema.

In most real-world projects, the schema migrations are identical across environments; the differences are usually in the data loaded or environment-specific configuration. This folder structure reflects that separation well while remaining easy to understand and maintain.



===================================================



Your structure is already close to a good multi-environment Liquibase setup. A cleaner approach is:

.
├── common/
│   ├── changelog.xml
│   └── changesets/
│
├── dev/
│   ├── changelog-dev.xml
│   └── changesets/
│
├── qa/
│   ├── changelog-qa.xml
│   └── changesets/
│
├── prod/
│   ├── changelog-prod.xml
│   └── changesets/
│
└── config/
    ├── liquibase-common.properties
    ├── liquibase-dev.properties
    ├── liquibase-qa.properties
    └── liquibase-prod.properties
1. Common properties

config/liquibase-common.properties

LIQUIBASE_SEARCH_PATH=/liquibase
LIQUIBASE_COMMAND_CHANGELOG_FILE=common/changelog.xml

2. Dev properties

config/liquibase-dev.properties

LIQUIBASE_SEARCH_PATH=/liquibase

LIQUIBASE_COMMAND_CHANGELOG_FILE=dev/changelog-dev.xml

LIQUIBASE_COMMAND_URL=jdbc:postgresql://dev-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=dev_password

3. QA properties

config/liquibase-qa.properties

LIQUIBASE_SEARCH_PATH=/liquibase

LIQUIBASE_COMMAND_CHANGELOG_FILE=qa/changelog-qa.xml

LIQUIBASE_COMMAND_URL=jdbc:postgresql://qa-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=qa_password

4. Prod properties

config/liquibase-prod.properties

LIQUIBASE_SEARCH_PATH=/liquibase

LIQUIBASE_COMMAND_CHANGELOG_FILE=prod/changelog-prod.xml

LIQUIBASE_COMMAND_URL=jdbc:postgresql://prod-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=prod_password
5. Include common changelog in environment changelogs

Example:

dev/changelog-dev.xml

<?xml version="1.0" encoding="UTF-8"?>
<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
       http://www.liquibase.org/xml/ns/dbchangelog
       http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.20.xsd">

    <include file="common/changelog.xml"/>

    <includeAll path="dev/changesets"/>

</databaseChangeLog>

qa/changelog-qa.xml

<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
       http://www.liquibase.org/xml/ns/dbchangelog
       http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.20.xsd">

    <include file="common/changelog.xml"/>

    <includeAll path="qa/changesets"/>

</databaseChangeLog>

prod/changelog-prod.xml

<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
       http://www.liquibase.org/xml/ns/dbchangelog
       http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.20.xsd">

    <include file="common/changelog.xml"/>

    <includeAll path="prod/changesets"/>

</databaseChangeLog>

6. Run per environment

Development:

liquibase \
  --defaults-file=config/liquibase-dev.properties \
  update

QA:

liquibase \
  --defaults-file=config/liquibase-qa.properties \
  update

Production:

liquibase \
  --defaults-file=config/liquibase-prod.properties \
  update
Optional improvement: avoid repeating common properties

You can use Liquibase property inheritance:

liquibase-dev.properties

liquibase.defaultsFile=config/liquibase-common.properties

LIQUIBASE_COMMAND_CHANGELOG_FILE=dev/changelog-dev.xml
LIQUIBASE_COMMAND_URL=jdbc:postgresql://dev-postgres:5432/example
LIQUIBASE_COMMAND_USERNAME=liquibase
LIQUIBASE_COMMAND_PASSWORD=dev_password

This keeps environment files small and makes changes like changelog location or search path apply everywhere.


==============================================



Name: Deploy Local

# PURPOSE: Deploy after merge. Mutates Local / CI PostgreSQL only.
# PR validation is handled separately by validate-pr.yml (no shared-DB writes).

on:
  push:
    branches: [main, poc/**]
    paths:
      - 'database/**'
      - 'docker/**'
      - '.github/workflows/deploy-local.yml'
  workflow_dispatch:

permissions:
  contents: read

concurrency:
  group: deploy-local-${{ github.ref }}
  cancel-in-progress: false

jobs:
  deploy-local:
    name: Deploy Local PostgreSQL
    runs-on: ubuntu-latest
    environment: Local

    services:
      postgres:
        image: postgres:16-alpine
        env:
          POSTGRES_DB: enterprise_db
          POSTGRES_USER: appuser
          POSTGRES_PASSWORD: apppassword
        ports:
          - 5432:5432
        options: >-
          --health-cmd "pg_isready -U appuser -d enterprise_db"
          --health-interval 5s
          --health-timeout 5s
          --health-retries 12
    env:
      DB_HOST: localhost
      DB_PORT: "5432"
      DB_NAME: enterprise_db
      DB_USERNAME: appuser
      DB_PASSWORD: apppassword
      LIQUIBASE_VERSION: "4.32.0"

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Bootstrap Liquibase metadata schema
        run: |
          sudo apt-get update -qq
          sudo apt-get install -y -qq postgresql-client >/dev/null
          PGPASSWORD="${DB_PASSWORD}" psql \
            -h "${DB_HOST}" -p "${DB_PORT}" -U "${DB_USERNAME}" -d "${DB_NAME}" \
            -c "CREATE SCHEMA IF NOT EXISTS liquibase_metadata;"
      - name: Setup Liquibase
        uses: liquibase/setup-liquibase@v1
        with:
          version: ${{ env.LIQUIBASE_VERSION }}
          edition: oss

      - name: Liquibase validate
        run: |
          liquibase \
            --defaults-file=database/environments/local.properties \
            --url="jdbc:postgresql://${DB_HOST}:${DB_PORT}/${DB_NAME}" \
            --username="${DB_USERNAME}" \
            --password="${DB_PASSWORD}" \
            validate
      - name: Liquibase update
        run: |
          liquibase \
            --defaults-file=database/environments/local.properties \
            --url="jdbc:postgresql://${DB_HOST}:${DB_PORT}/${DB_NAME}" \
            --username="${DB_USERNAME}" \
            --password="${DB_PASSWORD}" \
            update
      - name: Verify DATABASECHANGELOG
        run: |
          liquibase \
            --defaults-file=database/environments/local.properties \
            --url="jdbc:postgresql://${DB_HOST}:${DB_PORT}/${DB_NAME}" \
            --username="${DB_USERNAME}" \
            --password="${DB_PASSWORD}" \
            history
          PGPASSWORD="${DB_PASSWORD}" psql \
            -h "${DB_HOST}" -p "${DB_PORT}" -U "${DB_USERNAME}" -d "${DB_NAME}" \
            -c "SELECT COUNT(*) AS applied_changesets FROM liquibase_metadata.databasechangelog;"
      - name: Verify schemas
        run: |
          PGPASSWORD="${DB_PASSWORD}" psql \
            -h "${DB_HOST}" -p "${DB_PORT}" -U "${DB_USERNAME}" -d "${DB_NAME}" \
            -v ON_ERROR_STOP=1 <<'SQL'
          DO $$
          DECLARE
            missing text;
          BEGIN
            SELECT string_agg(s, ', ') INTO missing
            FROM unnest(ARRAY['patient','workflow','audit','notification','reporting','liquibase_metadata']) AS s
            WHERE NOT EXISTS (SELECT 1 FROM pg_namespace n WHERE n.nspname = s);
            IF missing IS NOT NULL THEN
              RAISE EXCEPTION 'Missing schemas: %', missing;
            END IF;
          END $$;
          SQL
      - name: Deployment summary
        if: always()
        run: |
          echo "## Deploy Local Summary" >> "$GITHUB_STEP_SUMMARY"
          echo "" >> "$GITHUB_STEP_SUMMARY"
          echo "| Item | Value |" >> "$GITHUB_STEP_SUMMARY"
          echo "|------|-------|" >> "$GITHUB_STEP_SUMMARY"
          echo "| Workflow | \`deploy-local.yml\` |" >> "$GITHUB_STEP_SUMMARY"
          echo "| Environment | Local |" >> "$GITHUB_STEP_SUMMARY"
          echo "| Result | \`${{ job.status }}\` |" >> "$GITHUB_STEP_SUMMARY"



