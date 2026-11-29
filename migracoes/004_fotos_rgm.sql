-- =====================================================================
-- migracoes/004_fotos_rgm.sql
-- Troca as fotos ilustrativas da quadra "RGM Academy - Campo Sintético"
-- pelas fotos reais da RGM. Só altera as fotos dessa quadra: reservas,
-- contas e o resto do banco continuam como estão (pode rodar com o site no ar).
--
-- As fotos ficam no front (bah_quadras_web/public/fotos/quadras/rgm/) e o
-- banco guarda o caminho relativo, então aparecem em qualquer endereço do site
-- (localhost, Tailscale...). O front precisa estar atualizado (git pull).
-- Rodar no Workbench (ou: mysql -u root -p < migracoes/004_fotos_rgm.sql).
-- =====================================================================
SET NAMES utf8mb4;
USE bah_quadras;

UPDATE quadras
SET imagem_url = '/fotos/quadras/rgm/campo-sintetico.jpg',
    imagens = JSON_ARRAY(
      '/fotos/quadras/rgm/vista-aerea.jpg',
      '/fotos/quadras/rgm/banco-de-reservas.jpg',
      '/fotos/quadras/rgm/gol.jpg',
      '/fotos/quadras/rgm/vestiario.jpg'
    )
WHERE nome = 'RGM Academy - Campo Sintético';

-- Confere: deve mostrar 1 linha com os caminhos /fotos/quadras/rgm/...
SELECT id, nome, imagem_url, imagens FROM quadras WHERE nome = 'RGM Academy - Campo Sintético';
