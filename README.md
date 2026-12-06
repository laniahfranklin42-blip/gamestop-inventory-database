# GameStop Inventory and Store Availability Database

Author: Laniah Franklin

## Project Overview
This database manages GameStop stores, products, suppliers,
inventory, customers, employees, and customer orders.

## Requirements
- Ubuntu
- MySQL 8.0 or newer
- Git

## Installation

Install the required software:

    sudo apt update
    sudo apt install -y mysql-server git

Clone the repository, enter the project folder, and run:

    bash scripts/setup.sh

## Run Queries

    sudo mysql gamestop_db < sql/05_queries.sql

## Reset Database

    bash scripts/reset.sh

WARNING: Reset deletes the existing gamestop_db database.

## Features
- Eight relational tables
- Primary and foreign keys
- 65 synthetic records
- 12 business queries
- Views and indexes
- Read-only database role
- Backup and restoration instructions
- Conceptual and logical ERDs
