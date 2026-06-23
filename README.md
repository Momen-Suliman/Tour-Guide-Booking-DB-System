
# Tour Guide Booking Database System

A relational database system designed to manage tour guides, customers, adventures, and bookings. This project implements comprehensive data integrity constraints, relational schemas, and complex SQL queries to enforce business rules for an outdoor adventure company.

## Project Structure

* **`Project1.sql`**: Full database script containing schema definitions (`CREATE TABLE`), integrity constraints, data insertion scripts (`INSERT INTO`), and transactional/analytical queries (`UPDATE`, `DELETE`, `SELECT`).
* **Documentation**: Detailed data dictionaries and runtime query verification screenshots.

## Database Schema & Architecture

The database consists of four core tables structured to maintain clean relational bounds and data integrity:

1. **`Guide`**: Tracks tour guides, their certification years, and their structural eligibility.
2. **`Customer`**: Stores customer profiles with unique email identifiers.
3. **`Adventure`**: Contains specific events (e.g., Hiking, Rafting, Skiing) with pricing, schedule, and assigned guides.
4. **`Booking`**: Maps customer reservations to scheduled adventures.

### Entity-Relationship Summary

* **Guide ── < Has Many > ── Adventure**
* **Customer ── < Has Many > ── Booking**
* **Adventure ── < Has Many > ── Booking**

---

## Business Rules & Integrity Constraints

The system strictly enforces business logic directly through structural database constraints:

* **Guide Certification Validation**: Employs a `CHECK` constraint ensuring guides certified after 2010 are explicitly marked `ELIGIBLE = 'TRUE'`, while older certifications default to `'FALSE'`.
* **Activity Classification**: Restricts adventure types via `ChkType` to `'Hiking'`, `'Rafting'`, or `'Skiing'`.
* **Price Caps**: Restricts rates via `ChkPrice` to remain strictly between \$20.00 and \$500.00.
* **Scheduling and Collision Safeguards**:
  * `ChkLocationDate`: Prevents multiple adventures from taking place at the same location on the same day.
  * `ChkGuide`: Ensures a guide cannot be double-booked on the same calendar day (limiting to one adventure per day).

---

## SQL Queries Implemented

The repository demonstrates practical application of operational and analytical SQL tasks:

* **Data Operations**: Simulates real-world changes, such as promotional price modifications (`UPDATE`) and cascading guide off-boarding (`DELETE`).
* **Subqueries & Aggregations**:
  * Tracks adventure counts assigned to active guides using conditional grouping.
  * Detects unassigned guides using uncorrelated subqueries (`NOT IN`).
  * Calculates running financial metrics like the average price grouped per activity type.
* **Complex Filters**: Identifies high-value customers with multiple active reservations using the `HAVING` clause.

## Getting Started

### Prerequisites
* MySQL or any standard relational database engine supporting standard SQL syntax.

### Installation & Execution
1. Clone the repository:
   ```bash
   git clone https://github.com/Momen-Suliman/Tour-Guide-Booking-DB-System.git
   ```