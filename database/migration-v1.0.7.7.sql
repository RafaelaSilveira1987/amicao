BEGIN;
-- Permite arquivamento por usuários ativos através da RPC restrita abaixo.
-- Mantém a política record_update existente e a proteção contra restauração por usuários comuns.
CREATE OR REPLACE FUNCTION public.guard_record() RETURNS trigger
LANGUAGE plpgsql SET search_path='' AS $$
BEGIN
 IF new.deleted_at IS DISTINCT FROM old.deleted_at AND NOT public.is_admin() THEN
  IF NOT (public.is_active() AND old.deleted_at IS NULL AND new.deleted_at IS NOT NULL) THEN
   RAISE EXCEPTION 'Operação de arquivamento não permitida' USING ERRCODE='42501';
  END IF;
 END IF;
 new.id=old.id;
 new.created_at=old.created_at;
 new.updated_at=now();
 RETURN new;
END $$;

CREATE OR REPLACE FUNCTION public.amicao_archive_record(p_id uuid, p_category text)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path='' AS $$
DECLARE affected integer;
BEGIN
 IF auth.uid() IS NULL OR NOT public.is_active() THEN
  RAISE EXCEPTION 'Acesso negado' USING ERRCODE='42501';
 END IF;
 IF p_category IS NULL OR p_category NOT IN ('adocao','restricao') THEN
  RAISE EXCEPTION 'Categoria inválida' USING ERRCODE='22023';
 END IF;
 UPDATE public.records SET deleted_at=now()
 WHERE id=p_id AND category=p_category AND deleted_at IS NULL;
 GET DIAGNOSTICS affected=ROW_COUNT;
 RETURN affected=1;
END $$;
REVOKE ALL ON FUNCTION public.amicao_archive_record(uuid,text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.amicao_archive_record(uuid,text) TO authenticated;
COMMIT;
