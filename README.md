# MARS Roofing Service Portal

## Overview
I built a lightweight web app for customers to submit and track their requests for roofing and solar services. Additionally I built an admin portal to view, triage, and update requests. The app is built with Ruby on Rails and uses JSON files for data storage. If it was used in production it would integrate with Procore and NetSuite. 

## Approach

I chose to build a prototype to show complete workflow. I've also included a diagram to show my planning of how Procore and NetSuite could be integrated and to show my thought process and planning before creating the application.

## How to Run

- Install dependencies using: 
bundle install

- Start the server: 
bin/dev

- Visit the customer portal at: 
http://localhost:3000

- Visit the admin portal at: 
http://localhost:3000/admin/requests

## What it does 

# For Customers: 
- Submit a service request for roofing or solars
- Get tracking ID and view status of requests

# For Admins: 
- View all requests in inbox with filtering options for status, category, service type and sevarity
- Update status of requests which automatically updates customer
- Post notes and updates visible to customers
- Monitor request timeline and history

## Tech Stack
- Rails 8.0.2 with Ruby 3.2.3
- Tailwind CSS + Flowbite components
- Stimulus for JavaScript (Used for dynamic categories which change based on service category type)
- JSON files (In production I would likely use PostgreSQL)

## Request Flow: 

# Customer flow: 
- Submit roofing or solar service request
- Recieve a tracking ID (MARS-XXXXXX)
- View status and see updates using tracking ID

# Admin flow: 
- View requests in inbox (can filter by status, category, service type and sevarity) 
- Update status as (submitted, triaged, scheduled, in_progress, completed)
- Post updates visible to customer
- Monitor request timeline and history

## Production Integrations: 

# NetSuite Integration:

- Automatically create cases when customers submit requests
- Sync customer data and service history
- Track billing and invoicing for completed work
- Create service contracts and agreements

# Procore Integration:

- Convert requests into work orders
- Assign crews based on service type (roofing vs. solar)
- Track job progress and update status
- Upload photos and documents

# Additional Features I would add in Production :

- Admin login authentication
- No customer login required. I think tracking IDs are efficient for request and tracking without need for account creation and login. The only downside to this method could be that users cannot view a history of all of their requests without looking them up individually. 
- Email notifications for status updates
- File uploads for photos of damage and documents (on both customer and admin side)
- Calendar integration for scheduling appointments (currently customers can manually enter availability)

## Project Structure: 
app/
├── controllers/
│   ├── requests_controller.rb      # Customer requests submission and tracking
│   └── admin/
│       ├── requests_controller.rb  # Admin inbox and status management
│       └── updates_controller.rb   # Admin timeline updates
├── services/
│   ├── json_store.rb              # Base JSON file storage
│   ├── service_request_store.rb   # Service request operations
│   └── request_update_store.rb    # Timeline and update operations
└── views/
    ├── home/                      # Landing page
    ├── requests/                  # Customer intake for and tracking page
    └── admin/                     # Admin portal and update page
