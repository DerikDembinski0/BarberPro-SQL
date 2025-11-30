-- Exemplos de UPDATEs e DELETEs

-- UPDATE 1: Atualizar status de um agendamento (confirmar)
UPDATE appointments
SET status = 'confirmado', updated_at = NOW()
WHERE appointment_id = 4 AND status = 'agendado';

-- UPDATE 2: Registrar duração real após atendimento
UPDATE appointments
SET actual_duration_min = 45, charged_price = 50.00, updated_at = NOW()
WHERE appointment_id = 4 AND status = 'agendado';

-- UPDATE 3: Corrigir telefone de um cliente
UPDATE clients
SET phone = '(69)99999-0010', updated_at = NOW()
WHERE client_id = 3;

-- DELETE 1: Remover um agendamento cancelado (condição segura)
DELETE FROM appointments
WHERE appointment_id = 10 AND status = 'cancelado';

-- DELETE 2: Remover relação barbeiro-serviço específica
DELETE FROM barber_services
WHERE barber_id = 3 AND service_id = 4;

-- DELETE 3: Remover cliente com checagem (somente se não tiver agendamentos futuros)
DELETE FROM clients
WHERE client_id = 99
  AND NOT EXISTS (SELECT 1 FROM appointments a WHERE a.client_id = clients.client_id AND a.appointment_date >= CURRENT_DATE);
