# Traffic Management System

A Ruby on Rails SaaS application for managing traffic information and fines.

## Features

### User Types
- **Anonymous Users**: Can view published notifications without logging in
- **Administrators**: Can manage notifications, vehicles, and fines
- **Individual Users**: Can view their vehicles, fines, and pay outstanding fines

### Functionality

#### Anonymous
- View latest notifications (last 7 days)
- Browse all published notifications
- Login

#### Administrators
- All anonymous functionality
- Manage profile
- CRUD operations for notifications
- Publish/unpublish notifications
- CRUD operations for vehicles
- CRUD operations for fines

#### Individual Users
- All anonymous functionality
- Manage profile
- View their vehicles
- View fines for their vehicles
- Pay outstanding fines (mock payment service)

## Setup

1. Install dependencies:
```bash
bundle install
```

2. Setup database:
```bash
rails db:create
rails db:migrate
rails db:seed
```

3. Start the server:
```bash
rails server
```

4. Visit `http://localhost:3000`

## Default Users

**Administrator:**
- Email: admin@example.com
- Password: admin123@...

**Individual User:**
- Email: user@example.com
- Password: user123@...

## Google SSO (create your own credentials)

#### 1. Create OAuth credentials in Google Cloud Console

1. Go to the Google Cloud Console and create or select a project.
2. Enable the **Google People API** if required.
3. Go to **APIs & Services → Credentials**.
4. Create **OAuth 2.0 Client ID** of type **Web application**.
5. Add an **Authorized redirect URI** for local development:

   - `http://localhost:3000/auth/google_oauth2/callback`

6. Copy the **Client ID** and **Client Secret**.

#### 2. Set environment variables (Windows PowerShell example)

```powershell
$env:GOOGLE_CLIENT_ID="your-google-client-id"
$env:GOOGLE_CLIENT_SECRET="your-google-client-secret"
```

Then start the Rails server:

```bash
bin/rails server
```

## API Documentation

### Public Endpoints

#### Notifications
- `GET /api/notifications`
- `GET /api/notifications/:id`

#### Fines
- `GET /api/fines`
- `GET /api/fines/:id`

### Admin Endpoints

- `GET /api/admin/fines/user/:user_id`
- `POST /api/admin/fines/:id/pay`

### Format Specification

1. **URL Extension:**
   - `/api/notifications.json`
   - `/api/notifications.xml`

2. **Accept Header:**
   - `Accept: application/json`
   - `Accept: application/xml`

3. **Default:**
   - If no format specified, defaults to JSON

## Technology Stack

- Ruby 3.4.7
- Rails 8.1.2
- SQLite3
- Bundler

## Database Schema

- **Users**: email, password_digest, name, surname, national_id, date_of_birth, phone, role
- **Notifications**: subject, body, published
- **Vehicles**: plate_number, vehicle_type, make, year, user_id
- **Fines**: reason, place, time_of_issue, amount, payment_status, penalty_amount, vehicle_id

## Project Structure

- `app/controllers/` - Application controllers
- `app/models/` - ActiveRecord models
- `app/views/` - ERB templates
- `config/routes.rb` - Route definitions
- `db/migrate/` - Database migrations


#### Developed for academic purposes as part of a university project.
