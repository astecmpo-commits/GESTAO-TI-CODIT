-- =========================================================================
-- SCRIPT DE MIGRAÇÃO COMPLETA PARA O SUPABASE (SISTEMA CODIF/ASTEC MPO)
-- =========================================================================
-- INSTRUÇÕES DE EXECUÇÃO:
-- 1. Acesse o painel do seu projeto no Supabase (https://supabase.com/dashboard).
-- 2. No menu lateral esquerdo, clique em "SQL Editor".
-- 3. Clique no botão "+ New query" para criar uma nova consulta.
-- 4. Copie TODO o conteúdo deste arquivo, cole na janela e clique em "Run" (ou Pressione Ctrl+Enter).
--
-- ESTE SCRIPT É SEGURO:
-- Ele cria todas as tabelas e adiciona automaticamente colunas que estiverem faltando
-- caso seu banco no Supabase já tenha tabelas criadas anteriormente.
-- =========================================================================

-- 1. TABELA DE USUÁRIOS (users)
CREATE TABLE IF NOT EXISTS users (
  id TEXT PRIMARY KEY,
  firstname TEXT,
  lastname TEXT,
  email TEXT,
  document TEXT,
  ramal TEXT,
  sala TEXT,
  cpuasset TEXT,
  monitorasset TEXT,
  ip TEXT,
  mac TEXT,
  status TEXT DEFAULT 'Ativo',
  registrationdate TEXT,
  department TEXT,
  gender TEXT
);

-- Garantir todas as colunas em tabelas existentes
ALTER TABLE users ADD COLUMN IF NOT EXISTS firstname TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS lastname TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS email TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS document TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS ramal TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS sala TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS cpuasset TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS monitorasset TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS ip TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mac TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'Ativo';
ALTER TABLE users ADD COLUMN IF NOT EXISTS registrationdate TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS department TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS gender TEXT;


-- 2. TABELA DE USUÁRIOS DO SISTEMA / LOGIN (system_users)
CREATE TABLE IF NOT EXISTS system_users (
  id TEXT PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  name TEXT NOT NULL,
  role TEXT DEFAULT 'user',
  lastlogin TEXT,
  isonline BOOLEAN DEFAULT FALSE,
  notebook TEXT,
  email TEXT
);

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS username TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS password TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS name TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS role TEXT DEFAULT 'user';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS lastlogin TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS isonline BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS notebook TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS email TEXT;


-- 3. TABELA DE HISTÓRICO DE EXPORTAÇÃO (export_history)
CREATE TABLE IF NOT EXISTS export_history (
  id TEXT PRIMARY KEY,
  userid TEXT,
  username TEXT,
  type TEXT,
  date TEXT,
  details TEXT
);

ALTER TABLE export_history ADD COLUMN IF NOT EXISTS userid TEXT;
ALTER TABLE export_history ADD COLUMN IF NOT EXISTS username TEXT;
ALTER TABLE export_history ADD COLUMN IF NOT EXISTS type TEXT;
ALTER TABLE export_history ADD COLUMN IF NOT EXISTS date TEXT;
ALTER TABLE export_history ADD COLUMN IF NOT EXISTS details TEXT;


-- 4. TABELA DE IMPRESSORAS (printers)
CREATE TABLE IF NOT EXISTS printers (
  id TEXT PRIMARY KEY,
  serial TEXT,
  hostname TEXT,
  ip TEXT,
  mac TEXT,
  model TEXT,
  room TEXT,
  date TEXT,
  status TEXT
);

ALTER TABLE printers ADD COLUMN IF NOT EXISTS serial TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS hostname TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS ip TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS mac TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS model TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS room TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS date TEXT;
ALTER TABLE printers ADD COLUMN IF NOT EXISTS status TEXT;


-- 5. TABELA DE LOGS DA ASTEC (astec_logs)
CREATE TABLE IF NOT EXISTS astec_logs (
  id TEXT PRIMARY KEY,
  "user" TEXT NOT NULL,
  date TEXT NOT NULL,
  resp TEXT,
  status TEXT,
  motivo TEXT
);

ALTER TABLE astec_logs ADD COLUMN IF NOT EXISTS "user" TEXT;
ALTER TABLE astec_logs ADD COLUMN IF NOT EXISTS date TEXT;
ALTER TABLE astec_logs ADD COLUMN IF NOT EXISTS resp TEXT;
ALTER TABLE astec_logs ADD COLUMN IF NOT EXISTS status TEXT;
ALTER TABLE astec_logs ADD COLUMN IF NOT EXISTS motivo TEXT;


-- 6. TABELA DE ESTOQUE DE NOTEBOOKS (stock_notebooks)
CREATE TABLE IF NOT EXISTS stock_notebooks (
  id TEXT PRIMARY KEY,
  brand TEXT,
  model TEXT,
  processor TEXT,
  memory TEXT,
  storage TEXT,
  assetnumber TEXT,
  serialnumber TEXT,
  status TEXT DEFAULT 'Disponível',
  dateadded TEXT,
  observations TEXT
);

ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS brand TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS model TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS processor TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS memory TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS storage TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS assetnumber TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS serialnumber TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'Disponível';
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS dateadded TEXT;
ALTER TABLE stock_notebooks ADD COLUMN IF NOT EXISTS observations TEXT;


-- 7. TABELA DE SUPRIMENTOS / ESTOQUE (stock_supplies)
CREATE TABLE IF NOT EXISTS stock_supplies (
  id TEXT PRIMARY KEY,
  name TEXT,
  product TEXT,
  quantity INTEGER DEFAULT 0,
  idealquantity INTEGER DEFAULT 0,
  dateadded TEXT,
  addedby TEXT,
  lastupdated TEXT
);

ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS name TEXT;
ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS product TEXT;
ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS quantity INTEGER DEFAULT 0;
ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS idealquantity INTEGER DEFAULT 0;
ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS dateadded TEXT;
ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS addedby TEXT;
ALTER TABLE stock_supplies ADD COLUMN IF NOT EXISTS lastupdated TEXT;


-- 8. TABELA DE RETIRADAS DE SUPRIMENTOS (stock_withdrawals)
CREATE TABLE IF NOT EXISTS stock_withdrawals (
  id TEXT PRIMARY KEY,
  supplyid TEXT,
  supplyname TEXT,
  product TEXT,
  quantity INTEGER DEFAULT 0,
  withdrawnby TEXT,
  datewithdrawn TEXT
);

ALTER TABLE stock_withdrawals ADD COLUMN IF NOT EXISTS supplyid TEXT;
ALTER TABLE stock_withdrawals ADD COLUMN IF NOT EXISTS supplyname TEXT;
ALTER TABLE stock_withdrawals ADD COLUMN IF NOT EXISTS product TEXT;
ALTER TABLE stock_withdrawals ADD COLUMN IF NOT EXISTS quantity INTEGER DEFAULT 0;
ALTER TABLE stock_withdrawals ADD COLUMN IF NOT EXISTS withdrawnby TEXT;
ALTER TABLE stock_withdrawals ADD COLUMN IF NOT EXISTS datewithdrawn TEXT;


-- 9. TABELA DE RESERVA DE SALAS DE REUNIÃO (meeting_bookings)
CREATE TABLE IF NOT EXISTS meeting_bookings (
  id TEXT PRIMARY KEY,
  roomid TEXT,
  roomname TEXT,
  title TEXT,
  date TEXT,
  starttime TEXT,
  endtime TEXT,
  requestername TEXT,
  requesteremail TEXT,
  requesterramal TEXT,
  secretaria TEXT,
  attendees INTEGER DEFAULT 1,
  equipment TEXT,
  createdat TEXT
);

ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS roomid TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS roomname TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS title TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS date TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS starttime TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS endtime TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS requestername TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS requesteremail TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS requesterramal TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS secretaria TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS attendees INTEGER DEFAULT 1;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS equipment TEXT;
ALTER TABLE meeting_bookings ADD COLUMN IF NOT EXISTS createdat TEXT;


-- 10. POLÍTICAS DE ACESSO (RLS - Row Level Security)
-- Desativa restrições de permissão para acesso direto via API do app
ALTER TABLE users DISABLE ROW LEVEL SECURITY;
ALTER TABLE system_users DISABLE ROW LEVEL SECURITY;
ALTER TABLE export_history DISABLE ROW LEVEL SECURITY;
ALTER TABLE printers DISABLE ROW LEVEL SECURITY;
ALTER TABLE astec_logs DISABLE ROW LEVEL SECURITY;
ALTER TABLE stock_notebooks DISABLE ROW LEVEL SECURITY;
ALTER TABLE stock_supplies DISABLE ROW LEVEL SECURITY;
ALTER TABLE stock_withdrawals DISABLE ROW LEVEL SECURITY;
ALTER TABLE meeting_bookings DISABLE ROW LEVEL SECURITY;


-- 10. INSERÇÃO DE DADOS INICIAIS (SEED)
-- Usuário Administrador Padrão
INSERT INTO system_users (id, username, password, name, role) 
VALUES ('1', 'andre.monteiro', '070979Am', 'André Monteiro', 'admin')
ON CONFLICT (username) DO NOTHING;

-- Usuário de Exemplo
INSERT INTO users (id, firstname, lastname, status, department)
VALUES ('1', 'Ricardo', 'Alberto Silva', 'Ativo', 'SEPLAN / ASTEC')
ON CONFLICT (id) DO NOTHING;
