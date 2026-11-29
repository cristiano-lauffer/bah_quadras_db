-- =====================================================================
-- migracoes/005_quadra_fenix.sql
-- Adiciona a Quadra Fênix (Canoas/RS) e a quadra de society dela, com a grade de horários.
-- Só INSERE: reservas, contas e o resto do banco continuam como estão (pode rodar com o site no ar).
-- Rodar de novo não duplica nada (confere pelo nome antes de inserir).
-- Rodar no Workbench (ou: mysql -u root -p < migracoes/005_quadra_fenix.sql).
-- =====================================================================
SET NAMES utf8mb4;
USE bah_quadras;

INSERT INTO empresas (nome, cnpj, telefone, endereco, perfil)
SELECT 'Quadra Fênix', NULL, '51992593492', 'Rua Canguçu, 451 - Mathias Velho, Canoas/RS', '{"telefone":"(51) 99259-3492","whatsapp":"(51) 99259-3492","instagram":"@quadrafenix","descricao":"A Quadra Fênix fica no bairro Mathias Velho, em Canoas, e é especializada em futebol society (Fut5/6), com gramado sintético e bola N10PRÓ-X. Tem escolinha de futebol do Sub-7 ao Sub-15, churrasqueiras, mesa de sinuca, bar com telão, estacionamento e gravação dos jogos.","endereco":{"rua":"Rua Canguçu","numero":"451","bairro":"Mathias Velho","cidade":"Canoas","estado":"RS"},"comodidades":["Gramado sintético","Escolinha de futebol","Churrasqueiras","Mesa de sinuca","Bar","Telão","Estacionamento","Gravação de jogos"],"bairro":"Mathias Velho","cidade":"Canoas/RS"}'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM empresas WHERE nome = 'Quadra Fênix');

SET @empresa = (SELECT id FROM empresas WHERE nome = 'Quadra Fênix' ORDER BY id LIMIT 1);

INSERT INTO quadras (empresa_id, tipo_quadra_id, nome, descricao, valor_hora, status, piso, cobertura, capacidade, comodidades, imagem_url, imagens, destaque, cobranca, minutos_bateria, mapa)
SELECT @empresa, 1, 'Quadra Fênix - Society', 'Quadra de futebol society para Fut5/6 com gramado sintético e bola N10PRÓ-X. Depois do jogo, a galera aproveita as churrasqueiras, o bar com telão e a mesa de sinuca. Os jogos podem ser gravados. Também tem escolinha de futebol do Sub-7 ao Sub-15.', 99, 'ativa', 'Grama sintética', NULL, 12, '["Gramado sintético", "Bola N10PRÓ-X", "Churrasqueiras", "Mesa de sinuca", "Bar com telão", "Estacionamento", "Gravação de jogos", "Escolinha de futebol (Sub-7 ao Sub-15)"]', 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?auto=format&fit=crop&w=1000&q=80', '["https://images.unsplash.com/photo-1518604666860-9ed391f76460?auto=format&fit=crop&w=1000&q=80", "https://images.unsplash.com/photo-1551958219-acbc608c6377?auto=format&fit=crop&w=1000&q=80"]', FALSE, 'hora', NULL, NULL
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM quadras WHERE nome = 'Quadra Fênix - Society');

SET @quadra = (SELECT id FROM quadras WHERE nome = 'Quadra Fênix - Society' ORDER BY id LIMIT 1);

-- Grade de horários: segunda a sábado 08h–23h, domingo 09h–20h (dia_semana: 0 = domingo)
INSERT INTO horarios (quadra_id, dia_semana, hora_inicio, hora_fim)
SELECT @quadra, g.dia, g.inicio, g.fim FROM (
    SELECT 0 AS dia, '09:00:00' AS inicio, '10:00:00' AS fim
    UNION ALL SELECT 0, '10:00:00', '11:00:00'
    UNION ALL SELECT 0, '11:00:00', '12:00:00'
    UNION ALL SELECT 0, '12:00:00', '13:00:00'
    UNION ALL SELECT 0, '13:00:00', '14:00:00'
    UNION ALL SELECT 0, '14:00:00', '15:00:00'
    UNION ALL SELECT 0, '15:00:00', '16:00:00'
    UNION ALL SELECT 0, '16:00:00', '17:00:00'
    UNION ALL SELECT 0, '17:00:00', '18:00:00'
    UNION ALL SELECT 0, '18:00:00', '19:00:00'
    UNION ALL SELECT 0, '19:00:00', '20:00:00'
    UNION ALL SELECT 1, '08:00:00', '09:00:00'
    UNION ALL SELECT 1, '09:00:00', '10:00:00'
    UNION ALL SELECT 1, '10:00:00', '11:00:00'
    UNION ALL SELECT 1, '11:00:00', '12:00:00'
    UNION ALL SELECT 1, '12:00:00', '13:00:00'
    UNION ALL SELECT 1, '13:00:00', '14:00:00'
    UNION ALL SELECT 1, '14:00:00', '15:00:00'
    UNION ALL SELECT 1, '15:00:00', '16:00:00'
    UNION ALL SELECT 1, '16:00:00', '17:00:00'
    UNION ALL SELECT 1, '17:00:00', '18:00:00'
    UNION ALL SELECT 1, '18:00:00', '19:00:00'
    UNION ALL SELECT 1, '19:00:00', '20:00:00'
    UNION ALL SELECT 1, '20:00:00', '21:00:00'
    UNION ALL SELECT 1, '21:00:00', '22:00:00'
    UNION ALL SELECT 1, '22:00:00', '23:00:00'
    UNION ALL SELECT 2, '08:00:00', '09:00:00'
    UNION ALL SELECT 2, '09:00:00', '10:00:00'
    UNION ALL SELECT 2, '10:00:00', '11:00:00'
    UNION ALL SELECT 2, '11:00:00', '12:00:00'
    UNION ALL SELECT 2, '12:00:00', '13:00:00'
    UNION ALL SELECT 2, '13:00:00', '14:00:00'
    UNION ALL SELECT 2, '14:00:00', '15:00:00'
    UNION ALL SELECT 2, '15:00:00', '16:00:00'
    UNION ALL SELECT 2, '16:00:00', '17:00:00'
    UNION ALL SELECT 2, '17:00:00', '18:00:00'
    UNION ALL SELECT 2, '18:00:00', '19:00:00'
    UNION ALL SELECT 2, '19:00:00', '20:00:00'
    UNION ALL SELECT 2, '20:00:00', '21:00:00'
    UNION ALL SELECT 2, '21:00:00', '22:00:00'
    UNION ALL SELECT 2, '22:00:00', '23:00:00'
    UNION ALL SELECT 3, '08:00:00', '09:00:00'
    UNION ALL SELECT 3, '09:00:00', '10:00:00'
    UNION ALL SELECT 3, '10:00:00', '11:00:00'
    UNION ALL SELECT 3, '11:00:00', '12:00:00'
    UNION ALL SELECT 3, '12:00:00', '13:00:00'
    UNION ALL SELECT 3, '13:00:00', '14:00:00'
    UNION ALL SELECT 3, '14:00:00', '15:00:00'
    UNION ALL SELECT 3, '15:00:00', '16:00:00'
    UNION ALL SELECT 3, '16:00:00', '17:00:00'
    UNION ALL SELECT 3, '17:00:00', '18:00:00'
    UNION ALL SELECT 3, '18:00:00', '19:00:00'
    UNION ALL SELECT 3, '19:00:00', '20:00:00'
    UNION ALL SELECT 3, '20:00:00', '21:00:00'
    UNION ALL SELECT 3, '21:00:00', '22:00:00'
    UNION ALL SELECT 3, '22:00:00', '23:00:00'
    UNION ALL SELECT 4, '08:00:00', '09:00:00'
    UNION ALL SELECT 4, '09:00:00', '10:00:00'
    UNION ALL SELECT 4, '10:00:00', '11:00:00'
    UNION ALL SELECT 4, '11:00:00', '12:00:00'
    UNION ALL SELECT 4, '12:00:00', '13:00:00'
    UNION ALL SELECT 4, '13:00:00', '14:00:00'
    UNION ALL SELECT 4, '14:00:00', '15:00:00'
    UNION ALL SELECT 4, '15:00:00', '16:00:00'
    UNION ALL SELECT 4, '16:00:00', '17:00:00'
    UNION ALL SELECT 4, '17:00:00', '18:00:00'
    UNION ALL SELECT 4, '18:00:00', '19:00:00'
    UNION ALL SELECT 4, '19:00:00', '20:00:00'
    UNION ALL SELECT 4, '20:00:00', '21:00:00'
    UNION ALL SELECT 4, '21:00:00', '22:00:00'
    UNION ALL SELECT 4, '22:00:00', '23:00:00'
    UNION ALL SELECT 5, '08:00:00', '09:00:00'
    UNION ALL SELECT 5, '09:00:00', '10:00:00'
    UNION ALL SELECT 5, '10:00:00', '11:00:00'
    UNION ALL SELECT 5, '11:00:00', '12:00:00'
    UNION ALL SELECT 5, '12:00:00', '13:00:00'
    UNION ALL SELECT 5, '13:00:00', '14:00:00'
    UNION ALL SELECT 5, '14:00:00', '15:00:00'
    UNION ALL SELECT 5, '15:00:00', '16:00:00'
    UNION ALL SELECT 5, '16:00:00', '17:00:00'
    UNION ALL SELECT 5, '17:00:00', '18:00:00'
    UNION ALL SELECT 5, '18:00:00', '19:00:00'
    UNION ALL SELECT 5, '19:00:00', '20:00:00'
    UNION ALL SELECT 5, '20:00:00', '21:00:00'
    UNION ALL SELECT 5, '21:00:00', '22:00:00'
    UNION ALL SELECT 5, '22:00:00', '23:00:00'
    UNION ALL SELECT 6, '08:00:00', '09:00:00'
    UNION ALL SELECT 6, '09:00:00', '10:00:00'
    UNION ALL SELECT 6, '10:00:00', '11:00:00'
    UNION ALL SELECT 6, '11:00:00', '12:00:00'
    UNION ALL SELECT 6, '12:00:00', '13:00:00'
    UNION ALL SELECT 6, '13:00:00', '14:00:00'
    UNION ALL SELECT 6, '14:00:00', '15:00:00'
    UNION ALL SELECT 6, '15:00:00', '16:00:00'
    UNION ALL SELECT 6, '16:00:00', '17:00:00'
    UNION ALL SELECT 6, '17:00:00', '18:00:00'
    UNION ALL SELECT 6, '18:00:00', '19:00:00'
    UNION ALL SELECT 6, '19:00:00', '20:00:00'
    UNION ALL SELECT 6, '20:00:00', '21:00:00'
    UNION ALL SELECT 6, '21:00:00', '22:00:00'
    UNION ALL SELECT 6, '22:00:00', '23:00:00'
) g
WHERE NOT EXISTS (SELECT 1 FROM horarios WHERE quadra_id = @quadra);

-- Confere: 1 empresa, 1 quadra e 101 horários
SELECT e.id AS empresa_id, e.nome AS empresa, q.id AS quadra_id, q.nome AS quadra,
       (SELECT COUNT(*) FROM horarios h WHERE h.quadra_id = q.id) AS horarios
FROM empresas e JOIN quadras q ON q.empresa_id = e.id
WHERE e.nome = 'Quadra Fênix';
