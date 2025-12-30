-- ============================================
-- FIX FUNCTION SEARCH PATH SECURITY WARNINGS
-- ============================================
-- This migration fixes the "function_search_path_mutable" security warning
-- by explicitly setting search_path on all functions.
-- See: https://supabase.com/docs/guides/database/database-linter?lint=0011_function_search_path_mutable

-- Fix update_updated_at_column function
CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;

-- Fix ensure_single_primary_photo function
CREATE OR REPLACE FUNCTION public.ensure_single_primary_photo()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
BEGIN
  IF NEW.is_primary = true THEN
    -- Unset other primary photos for this user
    UPDATE profile_photos
    SET is_primary = false
    WHERE user_id = NEW.user_id
      AND id != COALESCE(NEW.id, '00000000-0000-0000-0000-000000000000'::uuid)
      AND is_primary = true;
  END IF;
  RETURN NEW;
END;
$$;

-- NOTE: The function 'update_certification_document_order' was created directly in Supabase
-- and is not in the migrations. To fix it, run this in the Supabase SQL Editor:
--
-- 1. First, get the current function definition:
--    SELECT pg_get_functiondef(oid) FROM pg_proc WHERE proname = 'update_certification_document_order';
--
-- 2. Then recreate it with the search_path fix by adding these lines after LANGUAGE plpgsql:
--    SECURITY INVOKER
--    SET search_path = public
