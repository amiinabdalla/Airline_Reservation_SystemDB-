# ✈️ Airline Reservation System Database

Sxb, kani waa mishiin weyn oo Database ah oo loogu talagalay maamulka duulimaadyada iyo tikidhada garoonka diyaaradaha! Waxaa lagu dhisay **Microsoft SQL Server** iyadoo loo adeegsaday **VS Code** nio.

---

## 🛠️ Tiirarka iyo Mishiinnada Database-ka (Tables)

Database-kan wuxuu ka kooban yahay miisas isku xiran oo si dilaal ah u shaqaynaya:
*   **`Air_Carafts`**: Mishiinka kaydiya aqoonsiga diyaaradaha, nooca ay yihiin (`Boeing/Airbus`), iyo wadarta kuraasta (`Total_Seat`).
*   **`Flights`**: Wuxuu maamulaa duulimaadyada, xilliga ay baxayaan, iyo diyaaradda qaadaysa.
*   **`Passengers`**: Waxaa ku jira xogta dadka rakaabka ah ee safraya sxb.
*   **`Bookings`**: Mishiinka ugu dambeeyey ee isku xira dadka iyo duulimaadyada si tikidhada loogu guuriyo (`Confirmed/Pending`).

---

## 🚀 Naqshadda Koodhka (SQL Features)
*   **Primary Keys & Foreign Keys**: Miisasku waxay isugu xiran yihiin sikhsaal ahaan si xogtu u noqoto mid aamin ah nio.
*   **Data Validation**: Isticmaalka `INT` ee kuraasta iyo `VARCHAR` ee lambarada aqoonsiga (sida `TK-647`).
*   **Automation**: Isticmaalka `DEFAULT getdate()` si mishiinku iskiis u qabsado taariikhda maanta.

---
---

## 📊 Business Insights Query (Flight Passenger Manifesto)
This advanced query joins multiple tables to generate a real-world flight manifesto, showing Passenger Name, Flight Status, and the specific Aircraft model they are flying on:

```sql
SELECT 
    P.fullname AS Passenger_Name,
    F.flight_number AS Flight_Number,
    A.aircraft_model AS Aircraft,
    B.booking_status AS Ticket_Status
FROM Bookings B
JOIN Passengers P ON B.passenger_id = P.id
JOIN Flights F ON B.flight_id = F.id
JOIN Air_Crafts A ON F.aircraft_id = A.id;
