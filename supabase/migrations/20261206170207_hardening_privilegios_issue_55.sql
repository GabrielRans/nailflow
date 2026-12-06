-- 1. Privilégios das tabelas e da view
REVOKE ALL ON public.materiais, public.movimentacoes, public.estudios, public.usuarios, public.materiais_baixo_estoque FROM anon;
REVOKE TRUNCATE, REFERENCES, TRIGGER, MAINTAIN
  ON public.materiais, public.movimentacoes, public.estudios, public.usuarios, public.materiais_baixo_estoque
  FROM authenticated, service_role;

-- 2. Privilégios padrão de objetos futuros criados pelo postgres
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public REVOKE TRUNCATE, REFERENCES, TRIGGER, MAINTAIN ON TABLES FROM anon, authenticated, service_role;

-- 3. Função SECURITY DEFINER
REVOKE EXECUTE ON FUNCTION public.obter_estudio_id_do_usuario_atual() FROM PUBLIC, anon;
GRANT  EXECUTE ON FUNCTION public.obter_estudio_id_do_usuario_atual() TO authenticated;
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM PUBLIC, anon, authenticated;

-- 4. Política ampla que permitia apagar ou alterar o estúdio pela API
DROP POLICY IF EXISTS "estudios_modify_admin" ON public.estudios;
