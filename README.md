# FCC Periodic Table Database

A PostgreSQL database and Bash utility for storing and looking up information about chemical elements.

## Contents

- `periodic_table.sql` — PostgreSQL schema and seed data
- `element.sh` — searches for an element by atomic number, symbol, or name

## Requirements

- PostgreSQL 12 or newer
- `psql`
- Bash

## Setup

1. Restore the database dump:

   ```bash
   psql -U postgres -f periodic_table.sql
   ```

2. Make the lookup script executable:

   ```bash
   chmod +x element.sh
   ```

## Usage

Pass an element's atomic number, symbol, or name:

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
```

The script connects to the `periodic_table` database as the `freecodecamp` database user.

## Database Model

The database contains three related tables:

- `elements` — atomic number, symbol, and element name
- `properties` — atomic mass, melting and boiling points, and element type
- `types` — element categories such as metal, nonmetal, and metalloid
