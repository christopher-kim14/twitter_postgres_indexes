FROM postgis/postgis:17-3.5

WORKDIR /tmp/db

RUN mkdir /data && chown postgres /data

# copy over the schema; files run in alphabetical order
COPY schema.sql /docker-entrypoint-initdb.d/01.sql
