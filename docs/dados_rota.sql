-- =====================================================================
-- SGBD: PostgreSQL 14+ com extensão PostGIS
-- Origem: requisitos RF/RNF/RN v1.0 e diagramas de classe
-- =====================================================================

CREATE EXTENSION IF NOT EXISTS postgis;

-- ---------------------------------------------------------------------
-- 1. Empresas e usuários
-- ---------------------------------------------------------------------

CREATE TABLE empresa (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome        VARCHAR(150) NOT NULL,
    ativa       BOOLEAN      NOT NULL DEFAULT TRUE,
    criada_em   TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- Passageiro e Administrador são perfis de Usuario (RF01, RF03, RF32).
CREATE TABLE usuario (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome            VARCHAR(150) NOT NULL,
    email           VARCHAR(254) NOT NULL,
    senha_hash      VARCHAR(255) NOT NULL,            -- RNF11, RN42: nunca texto puro
    perfil          VARCHAR(20)  NOT NULL DEFAULT 'PASSAGEIRO',
    ativo           BOOLEAN      NOT NULL DEFAULT TRUE,
    criado_em       TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT ck_usuario_perfil CHECK (perfil IN ('PASSAGEIRO', 'ADMINISTRADOR'))
);

-- RF02: impedir cadastro com e-mail já utilizado (sem diferenciar maiúsculas).
CREATE UNIQUE INDEX uq_usuario_email ON usuario (lower(email));

-- ---------------------------------------------------------------------
-- 2. Linhas, itinerários e pontos de parada
-- ---------------------------------------------------------------------

CREATE TABLE linha (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    empresa_id  BIGINT       NOT NULL REFERENCES empresa (id),   -- RN04
    codigo      VARCHAR(20)  NOT NULL,
    nome        VARCHAR(150) NOT NULL,
    origem      VARCHAR(150),
    destino     VARCHAR(150),
    ativa       BOOLEAN      NOT NULL DEFAULT TRUE,              -- RN14
    criada_em   TIMESTAMPTZ  NOT NULL DEFAULT now(),
    CONSTRAINT uq_linha_codigo_empresa UNIQUE (empresa_id, codigo)  -- RN02
);

CREATE INDEX ix_linha_ativa  ON linha (ativa);
CREATE INDEX ix_linha_codigo ON linha (codigo);
CREATE INDEX ix_linha_nome   ON linha (lower(nome));             -- RF07

CREATE TABLE itinerario (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    linha_id    BIGINT      NOT NULL REFERENCES linha (id),      -- RN15
    sentido     VARCHAR(30) NOT NULL,                            -- RN18: sentido ou variante
    ativo       BOOLEAN     NOT NULL DEFAULT TRUE,
    criado_em   TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_itinerario_linha_sentido UNIQUE (linha_id, sentido)
);

CREATE TABLE ponto_parada (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- RN26
    nome        VARCHAR(150)     NOT NULL,
    latitude    DOUBLE PRECISION NOT NULL,
    longitude   DOUBLE PRECISION NOT NULL,
    ativo       BOOLEAN          NOT NULL DEFAULT TRUE,          -- RN28
    criado_em   TIMESTAMPTZ      NOT NULL DEFAULT now(),
    geom        geography(Point, 4326) GENERATED ALWAYS AS (
                    ST_SetSRID(ST_MakePoint(longitude, latitude), 4326)::geography
                ) STORED,
    CONSTRAINT ck_ponto_latitude  CHECK (latitude  BETWEEN -90  AND 90),   -- RN27
    CONSTRAINT ck_ponto_longitude CHECK (longitude BETWEEN -180 AND 180)
);

-- RNF03, RN31: índice geográfico para busca de pontos próximos (RF15).
CREATE INDEX ix_ponto_parada_geom ON ponto_parada USING GIST (geom);

-- Associação itinerário x ponto, com a ordem de passagem (RN16, RN17, RN29, RN30).
CREATE TABLE itinerario_parada (
    id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    itinerario_id    BIGINT  NOT NULL REFERENCES itinerario (id) ON DELETE CASCADE,
    ponto_parada_id  BIGINT  NOT NULL REFERENCES ponto_parada (id),
    ordem            INTEGER NOT NULL,
    CONSTRAINT ck_itinerario_parada_ordem CHECK (ordem > 0),
    CONSTRAINT uq_itinerario_ordem UNIQUE (itinerario_id, ordem)
);

CREATE INDEX ix_itinerario_parada_ponto ON itinerario_parada (ponto_parada_id);

-- RF19, RN25: horários programados, separados das previsões em tempo real.
CREATE TABLE horario_programado (
    id                    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    itinerario_parada_id  BIGINT NOT NULL REFERENCES itinerario_parada (id) ON DELETE CASCADE,
    horario               TIME   NOT NULL,
    CONSTRAINT uq_horario_programado UNIQUE (itinerario_parada_id, horario)
);

-- ---------------------------------------------------------------------
-- 3. Veículos e localização GPS
-- ---------------------------------------------------------------------

CREATE TABLE veiculo (
    id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    linha_id       BIGINT      NOT NULL REFERENCES linha (id),   -- RN03
    identificacao  VARCHAR(30) NOT NULL UNIQUE,                  -- RN08
    ativo          BOOLEAN     NOT NULL DEFAULT TRUE,
    criado_em      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX ix_veiculo_linha ON veiculo (linha_id);

-- Dispositivos ou integrações autorizados a enviar posições (RF29, RN07).
CREATE TABLE fonte_gps (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome            VARCHAR(150) NOT NULL,
    chave_hash      VARCHAR(255) NOT NULL,                       -- RNF13: credencial só como hash
    autorizada      BOOLEAN      NOT NULL DEFAULT TRUE,
    criada_em       TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- RF11, RF12, RF30, RF31, RN09 a RN12.
-- Para RNF05, avalie particionar por data_hora (RANGE) conforme a política de retenção (RNF19, RN47).
CREATE TABLE posicao_gps (
    id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    veiculo_id   BIGINT           NOT NULL REFERENCES veiculo (id),    -- RN08
    fonte_gps_id BIGINT           NOT NULL REFERENCES fonte_gps (id),  -- RN07
    latitude     DOUBLE PRECISION NOT NULL,
    longitude    DOUBLE PRECISION NOT NULL,
    data_hora    TIMESTAMPTZ      NOT NULL,                            -- RN10
    recebida_em  TIMESTAMPTZ      NOT NULL DEFAULT now(),
    CONSTRAINT ck_posicao_latitude  CHECK (latitude  BETWEEN -90  AND 90),   -- RN09, RN11
    CONSTRAINT ck_posicao_longitude CHECK (longitude BETWEEN -180 AND 180)
);

CREATE INDEX ix_posicao_veiculo_data ON posicao_gps (veiculo_id, data_hora DESC);

-- RN12: posição mais recente válida de cada veículo.
-- O limite de atualidade (RN13, RNF08) é configurável e deve ser comparado
-- com "segundos_desde_posicao" na aplicação, após os testes com a fonte real (obs. 1).
CREATE VIEW vw_posicao_atual AS
SELECT DISTINCT ON (p.veiculo_id)
       p.veiculo_id,
       v.identificacao,
       v.linha_id,
       p.latitude,
       p.longitude,
       p.data_hora,
       EXTRACT(EPOCH FROM (now() - p.data_hora))::BIGINT AS segundos_desde_posicao
FROM posicao_gps p
JOIN veiculo v ON v.id = p.veiculo_id
WHERE v.ativo
ORDER BY p.veiculo_id, p.data_hora DESC;

-- RF17, RF18, RN20 a RN24: previsão sempre tratada como estimativa (RN22).
CREATE TABLE previsao_chegada (
    id                 BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    veiculo_id         BIGINT      NOT NULL REFERENCES veiculo (id),
    ponto_parada_id    BIGINT      NOT NULL REFERENCES ponto_parada (id),
    minutos_estimados  INTEGER,
    calculada_em       TIMESTAMPTZ NOT NULL DEFAULT now(),
    disponivel         BOOLEAN     NOT NULL DEFAULT TRUE,
    CONSTRAINT ck_previsao_minutos CHECK (minutos_estimados IS NULL OR minutos_estimados >= 0),
    -- RN24: sem dados suficientes, a previsão fica indisponível (sem valor).
    CONSTRAINT ck_previsao_disponivel CHECK (disponivel = (minutos_estimados IS NOT NULL))
);

CREATE INDEX ix_previsao_ponto_calculada ON previsao_chegada (ponto_parada_id, calculada_em DESC);
CREATE INDEX ix_previsao_veiculo         ON previsao_chegada (veiculo_id, calculada_em DESC);

-- ---------------------------------------------------------------------
-- 4. Alertas de serviço
-- ---------------------------------------------------------------------

CREATE TABLE alerta_servico (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo      VARCHAR(150) NOT NULL,
    descricao   TEXT         NOT NULL,
    ativo       BOOLEAN      NOT NULL DEFAULT TRUE,
    criado_em   TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE alerta_servico_linha (
    alerta_servico_id  BIGINT NOT NULL REFERENCES alerta_servico (id) ON DELETE CASCADE,
    linha_id           BIGINT NOT NULL REFERENCES linha (id),
    PRIMARY KEY (alerta_servico_id, linha_id)
);

-- ---------------------------------------------------------------------
-- 5. Favoritos
-- ---------------------------------------------------------------------

CREATE TABLE favorito (
    id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    usuario_id       BIGINT      NOT NULL REFERENCES usuario (id) ON DELETE CASCADE,  -- RN32
    linha_id         BIGINT      REFERENCES linha (id) ON DELETE CASCADE,
    ponto_parada_id  BIGINT      REFERENCES ponto_parada (id) ON DELETE CASCADE,
    criado_em        TIMESTAMPTZ NOT NULL DEFAULT now(),
    -- RN33: ou uma linha, ou um ponto, nunca ambos.
    CONSTRAINT ck_favorito_tipo CHECK (
        (linha_id IS NOT NULL AND ponto_parada_id IS NULL) OR
        (linha_id IS NULL AND ponto_parada_id IS NOT NULL)
    )
);

-- RN34: sem duplicidade por usuário.
CREATE UNIQUE INDEX uq_favorito_linha
    ON favorito (usuario_id, linha_id) WHERE linha_id IS NOT NULL;
CREATE UNIQUE INDEX uq_favorito_ponto
    ON favorito (usuario_id, ponto_parada_id) WHERE ponto_parada_id IS NOT NULL;

-- ---------------------------------------------------------------------
-- 6. Notificações
-- ---------------------------------------------------------------------

CREATE TABLE notificacao (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    usuario_id  BIGINT       NOT NULL REFERENCES usuario (id) ON DELETE CASCADE,  -- RN36
    titulo      VARCHAR(150) NOT NULL,                                            -- RN38
    mensagem    TEXT         NOT NULL,
    lida        BOOLEAN      NOT NULL DEFAULT FALSE,                              -- RN39
    criada_em   TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE INDEX ix_notificacao_usuario ON notificacao (usuario_id, lida, criada_em DESC);

CREATE TABLE preferencia_notificacao (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    usuario_id  BIGINT  NOT NULL UNIQUE REFERENCES usuario (id) ON DELETE CASCADE,
    habilitada  BOOLEAN NOT NULL DEFAULT TRUE                                     -- RN37
);

-- ---------------------------------------------------------------------
-- 7. Consulta de exemplo: pontos de parada ativos num raio (RF15, RN31)
-- Parâmetros: :lon, :lat, :raio_metros
-- ---------------------------------------------------------------------
-- SELECT id, nome,
--        ST_Distance(geom, ST_SetSRID(ST_MakePoint(:lon, :lat), 4326)::geography) AS distancia_m
-- FROM ponto_parada
-- WHERE ativo
--   AND ST_DWithin(geom, ST_SetSRID(ST_MakePoint(:lon, :lat), 4326)::geography, :raio_metros)
-- ORDER BY distancia_m;