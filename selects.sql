-- Consultas de exemplo (SELECT) para BarberPro

-- 1) Listar próximos agendamentos (ordenados por data/hora)
SELECT a.appointment_id, c.name AS client_name, b.name AS barber_name, s.service_name,
       a.appointment_date, a.start_time, a.status
FROM appointments a
JOIN clients c ON a.client_id = c.client_id
JOIN barbers b ON a.barber_id = b.barber_id
JOIN services s ON a.service_id = s.service_id
WHERE a.appointment_date >= CURRENT_DATE
ORDER BY a.appointment_date, a.start_time
LIMIT 20;

-- 2) Histórico de atendimentos por cliente
SELECT c.client_id, c.name, a.appointment_id, a.appointment_date, s.service_name, a.charged_price
FROM clients c
JOIN appointments a ON c.client_id = a.client_id
JOIN services s ON a.service_id = s.service_id
WHERE c.client_id = 1
ORDER BY a.appointment_date DESC
LIMIT 10;

-- 3) Serviços mais vendidos (contagem)
SELECT s.service_name, COUNT(*) AS times_booked, SUM(a.charged_price) AS total_revenue
FROM services s
JOIN appointments a ON s.service_id = a.service_id
WHERE a.status = 'concluido'
GROUP BY s.service_name
ORDER BY times_booked DESC
LIMIT 10;

-- 4) Barbeiros e suas disponibilidades no dia
SELECT b.barber_id, b.name, av.day_of_week, av.start_time, av.end_time
FROM barbers b
LEFT JOIN availabilities av ON b.barber_id = av.barber_id
ORDER BY b.name, av.day_of_week;
